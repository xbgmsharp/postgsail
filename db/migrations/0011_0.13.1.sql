-- +goose Up

set timezone to 'UTC';

-- +goose StatementBegin
-- DROP FUNCTION public.send_email_py_fn(text, jsonb, jsonb);

-- Update public.send_email_py_fn to include parameter replacement in title
CREATE OR REPLACE FUNCTION public.send_email_py_fn(email_type text, _user jsonb, app jsonb)
 RETURNS void
 TRANSFORM FOR TYPE jsonb
 LANGUAGE plpython3u
AS $function$
    # Import smtplib for the actual sending function
    import smtplib
    import requests

    # Import the email modules we need
    from email.message import EmailMessage
    from email.utils import formatdate,make_msgid
    from email.mime.text import MIMEText

    # url
    from urllib.parse import urljoin

    # Use the shared cache to avoid preparing the email metadata
    if email_type in SD:
        plan = SD[email_type]
    # A prepared statement from Python
    else:
        plan = plpy.prepare("SELECT * FROM email_templates WHERE name = $1", ["text"])
        SD[email_type] = plan

    # Execute the statement with the email_type param and limit to 1 result
    rv = plpy.execute(plan, [email_type], 1)
    email_subject = rv[0]['email_subject']
    email_content = rv[0]['email_content']

    # Replace fields using input jsonb obj
    if not _user or not app:
        plpy.notice('send_email_py_fn Parameters [{}] [{}]'.format(_user, app))
        plpy.error('Error missing parameters')
        return None

    def clean_url(base, path):
        base = base.rstrip('/') + '/'
        path = '/' + '/'.join(filter(None, path.split('/')))
        return urljoin(base, path)

    if 'logbook_name' in _user and _user['logbook_name']:
        email_content = email_content.replace('__LOGBOOK_NAME__', str(_user['logbook_name']))
    if 'logbook_link' in _user and _user['logbook_link']:
        email_content = email_content.replace('__LOGBOOK_LINK__', str(_user['logbook_link']))
    if 'logbook_stats' in _user and _user['logbook_stats']:
        email_content = email_content.replace('__LOGBOOK_STATS__', str(_user['logbook_stats']))
    if 'video_link' in _user and _user['video_link'] and 'app.videos_url' in app and app['app.videos_url']:
        email_content = email_content.replace('__VIDEO_LINK__', clean_url(app['app.videos_url'], str(_user['video_link'])))
    if 'recipient' in _user and _user['recipient']:
        email_content = email_content.replace('__RECIPIENT__', _user['recipient'])
    if 'boat' in _user and _user['boat']:
        email_content = email_content.replace('__BOAT__', _user['boat'])
        email_subject = email_subject.replace('__BOAT__', _user['boat'])
    if 'badge' in _user and _user['badge']:
        email_content = email_content.replace('__BADGE_NAME__', _user['badge'])
    if 'badge_stats' in _user and _user['badge_stats']:
        email_content = email_content.replace('__BADGE_STATS__', str(_user['badge_stats']))
    if 'otp_code' in _user and _user['otp_code']:
        email_content = email_content.replace('__OTP_CODE__', _user['otp_code'])
    if 'reset_qs' in _user and _user['reset_qs']:
        email_content = email_content.replace('__RESET_QS__', _user['reset_qs'])
    if 'alert' in _user and _user['alert']:
        email_content = email_content.replace('__ALERT__', _user['alert'])
    if 'rejection_reason' in _user and _user['rejection_reason']:
        email_content = email_content.replace('__REJECTION_REASON__', str(_user['rejection_reason']))
    if 'rejection_count' in _user and _user['rejection_count']:
        email_content = email_content.replace('__REJECTION_COUNT__', str(_user['rejection_count']))

    if 'app.url' in app and app['app.url']:
        email_content = email_content.replace('__APP_URL__', app['app.url'])

    email_from = 'root@localhost'
    if 'app.email_from' in app and app['app.email_from']:
        email_from = 'PostgSail <' + app['app.email_from'] + '>'
    #plpy.notice('Sending email from [{}] [{}]'.format(email_from, app['app.email_from']))

    email_to = 'root@localhost'
    if 'email' in _user and _user['email']:
        email_to = _user['email']
        #plpy.notice('Sending email to [{}] [{}]'.format(email_to, _user['email']))
    else:
        plpy.error('Error email to')
        return None

    if email_type == 'logbook':
        msg = EmailMessage()
        msg.set_content(email_content)
    else:
        msg = MIMEText(email_content, 'plain', 'utf-8')

    msg["Subject"] = email_subject
    msg["From"] = email_from
    msg["To"] = email_to
    msg["Date"] = formatdate()
    msg["Message-ID"] = make_msgid()

    if email_type == 'logbook' and 'logbook_img' in _user and _user['logbook_img'] and 'app.gis_url' in app and app['app.gis_url']:
        # Create a Content-ID for the image
        image_cid = make_msgid()
        # Transform HTML template
        logbook_link = '{__APP_URL__}/log/{__LOGBOOK_LINK__}'.format( __APP_URL__=app['app.url'], __LOGBOOK_LINK__=str(_user['logbook_link']))
        timelapse_link = '{__APP_URL__}/timelapse/{__LOGBOOK_LINK__}'.format( __APP_URL__=app['app.url'], __LOGBOOK_LINK__=str(_user['logbook_link']))
        email_content = email_content.replace('\n', '<br/>')
        email_content = email_content.replace(logbook_link, '<a href="{logbook_link}">{logbook_link}</a>'.format(logbook_link=str(logbook_link)))
        email_content = email_content.replace(timelapse_link, '<a href="{timelapse_link}">{timelapse_link}</a>'.format(timelapse_link=str(timelapse_link)))
        email_content = email_content.replace(str(_user['logbook_name']), '<a href="{logbook_link}">{logbook_name}</a>'.format(logbook_link=str(logbook_link), logbook_name=str(_user['logbook_name'])))
        # Set an alternative html body
        msg.add_alternative("""\
<html>
    <body>
        <p>{email_content}</p>
        <img src="cid:{image_cid}">
    </body>
</html>
""".format(email_content=email_content, image_cid=image_cid[1:-1]), subtype='html')
        # sendMessage via requests
        headers = { 'User-Agent': 'PostgSail', 'From': 'postgsail@localhost'}
        if 'ua' in _user and _user['ua']:
            headers["User-Agent"] = _user['ua']
            headers["From"] = _user['app.email_from']
        img_url = '{}'.format(clean_url(app['app.gis_url'], str(_user['logbook_img'])))
        response = requests.get(img_url, headers=headers, stream=True, timeout=(5, 60))
        if response.status_code == 200:
            msg.get_payload()[1].add_related(response.raw.data,
                                            maintype='image', 
                                            subtype='png', 
                                            cid=image_cid)

    server_smtp = 'localhost'
    if 'app.email_server' in app and app['app.email_server']:
        server_smtp = app['app.email_server']
    #plpy.notice('Sending server [{}] [{}]'.format(server_smtp, app['app.email_server']))

    # Send the message via our own SMTP server.
    try:
        # send your message with credentials specified above
        with smtplib.SMTP(server_smtp, 587) as server:
            if 'app.email_user' in app and app['app.email_user'] \
                and 'app.email_pass' in app and app['app.email_pass']:
                server.starttls()
                server.login(app['app.email_user'], app['app.email_pass'])
            #server.send_message(msg)
            server.sendmail(msg["From"], msg["To"], msg.as_string())
            server.quit()
        # tell the script to report if your message was sent or which errors need to be fixed
        plpy.notice('Sent email successfully to [{}] [{}]'.format(msg["To"], msg["Subject"]))
        return None
    except OSError as error:
        plpy.error('OS Error occurred: ' + str(error))
    except smtplib.SMTPConnectError:
        plpy.error('Failed to connect to the server. Bad connection settings?')
    except smtplib.SMTPServerDisconnected:
        plpy.error('Failed to connect to the server. Wrong user/password?')
    except smtplib.SMTPException as e:
        plpy.error('SMTP error occurred: ' + str(e))
$function$
;

COMMENT ON FUNCTION public.send_email_py_fn(text, jsonb, jsonb) IS 'Send email notification using plpython3u';

-- DROP FUNCTION public.send_pushover_py_fn(text, jsonb, jsonb);
-- Update public.send_pushover_py_fn to include parameter replacement in title
CREATE OR REPLACE FUNCTION public.send_pushover_py_fn(message_type text, _user jsonb, app jsonb)
 RETURNS void
 TRANSFORM FOR TYPE jsonb
 LANGUAGE plpython3u
AS $function$
    """
    https://pushover.net/api#messages
    Send a notification to a pushover user
    """
    import requests
    from urllib.parse import urljoin

    # Use the shared cache to avoid preparing the email metadata
    if message_type in SD:
        plan = SD[message_type]
    # A prepared statement from Python
    else:
        plan = plpy.prepare("SELECT * FROM email_templates WHERE name = $1", ["text"])
        SD[message_type] = plan

    # Execute the statement with the message_type param and limit to 1 result
    rv = plpy.execute(plan, [message_type], 1)
    pushover_title = rv[0]['pushover_title']
    pushover_message = rv[0]['pushover_message']

    def clean_url(base, path):
        base = base.rstrip('/') + '/'
        path = '/' + '/'.join(filter(None, path.split('/')))
        return urljoin(base, path)

    # Replace fields using input jsonb obj
    if 'logbook_name' in _user and _user['logbook_name']:
        pushover_message = pushover_message.replace('__LOGBOOK_NAME__', _user['logbook_name'])
    if 'logbook_link' in _user and _user['logbook_link']:
        pushover_message = pushover_message.replace('__LOGBOOK_LINK__', str(_user['logbook_link']))
    if 'video_link' in _user and _user['video_link'] and 'app.videos_url' in app and app['app.videos_url']:
        pushover_message = pushover_message.replace('__VIDEO_LINK__', clean_url(app['app.videos_url'], str(_user['video_link'])))
    if 'recipient' in _user and _user['recipient']:
        pushover_message = pushover_message.replace('__RECIPIENT__', _user['recipient'])
    if 'boat' in _user and _user['boat']:
        pushover_message = pushover_message.replace('__BOAT__', _user['boat'])
        pushover_title = pushover_title.replace('__BOAT__', _user['boat'])
    if 'badge' in _user and _user['badge']:
        pushover_message = pushover_message.replace('__BADGE_NAME__', _user['badge'])
    if 'alert' in _user and _user['alert']:
        pushover_message = pushover_message.replace('__ALERT__', _user['alert'])

    if 'app.url' in app and app['app.url']:
        pushover_message = pushover_message.replace('__APP_URL__', app['app.url'])

    pushover_token = None
    if 'app.pushover_app_token' in app and app['app.pushover_app_token']:
        pushover_token = app['app.pushover_app_token']
    else:
        plpy.error('Error no pushover token defined, check app settings')
        return None
    pushover_user = None
    if 'pushover_user_key' in _user and _user['pushover_user_key']:
        pushover_user = _user['pushover_user_key']
    else:
        plpy.error('Error no pushover user token defined, check user settings')
        return None

    headers = {"User-Agent": "PostgSail", "From": "postgsail@localhost"}
    if 'ua' in _user and _user['ua']:
        headers["User-Agent"] = _user['ua']
        headers["From"] = _user['app.email_from']

    if message_type == 'logbook' and 'logbook_img' in _user and _user['logbook_img'] and 'app.gis_url' in app and app['app.gis_url']:
        # Send notification with gis image logbook as attachment
        img_url = '{}'.format(clean_url(app['app.gis_url'], str(_user['logbook_img'])))
        response = requests.get(img_url, headers=headers, stream=True, timeout=(5, 60))
        if response.status_code == 200:
            r = requests.post("https://api.pushover.net/1/messages.json", data = {
                "token": pushover_token,
                "user": pushover_user,
                "title": pushover_title,
                "message": pushover_message,
                "html": 1
            }, files = {
                "attachment": (str(_user['logbook_img']), response.raw.data, "image/png")
            }, headers=headers, timeout=(60, 60))
    else:
        r = requests.post("https://api.pushover.net/1/messages.json", data = {
                "token": pushover_token,
                "user": pushover_user,
                "title": pushover_title,
                "message": pushover_message,
                "html": 1
        }, headers=headers, timeout=(60, 60))

    #print(r.text)
    # Return ?? or None if not found
    #plpy.notice('Sent pushover successfully to [{}] [{}]'.format(r.text, r.status_code))
    if r.status_code == 200:
        plpy.notice('Sent pushover successfully to [{}] [{}] [{}]'.format(pushover_user, pushover_title, r.text))
    else:
        plpy.error('Failed to send pushover')
    return None
$function$
;

COMMENT ON FUNCTION public.send_pushover_py_fn(text, jsonb, jsonb) IS 'Send pushover notification using plpython3u';

-- Update public.send_telegram_py_fn to include parameter replacement in title
CREATE OR REPLACE FUNCTION public.send_telegram_py_fn(message_type text, _user jsonb, app jsonb)
 RETURNS void
 TRANSFORM FOR TYPE jsonb
 LANGUAGE plpython3u
AS $function$
    """
    https://core.telegram.org/bots/api#sendmessage
    Send a message to a telegram user or group specified on chatId
    chat_id must be a number!
    """
    import requests
    import json
    from urllib.parse import urljoin

    # Use the shared cache to avoid preparing the email metadata
    if message_type in SD:
        plan = SD[message_type]
    # A prepared statement from Python
    else:
        plan = plpy.prepare("SELECT * FROM email_templates WHERE name = $1", ["text"])
        SD[message_type] = plan

    # Execute the statement with the message_type param and limit to 1 result
    rv = plpy.execute(plan, [message_type], 1)
    telegram_title = rv[0]['pushover_title']
    telegram_message = rv[0]['pushover_message']

    def clean_url(base, path):
        base = base.rstrip('/') + '/'
        path = '/' + '/'.join(filter(None, path.split('/')))
        return urljoin(base, path)

    #plpy.notice('Video Debug [{}] [{}] [{}]'.format(clean_url(app['app.videos_url'], str(_user['video_link'])), str(app['app.videos_url']), str(_user['video_link'])))

    # Replace fields using input jsonb obj
    if 'logbook_name' in _user and _user['logbook_name']:
        telegram_message = telegram_message.replace('__LOGBOOK_NAME__', _user['logbook_name'])
    if 'logbook_link' in _user and _user['logbook_link']:
        telegram_message = telegram_message.replace('__LOGBOOK_LINK__', str(_user['logbook_link']))
    if 'video_link' in _user and _user['video_link'] and 'app.videos_url' in app and app['app.videos_url']:
        telegram_message = telegram_message.replace('__VIDEO_LINK__', clean_url(app['app.videos_url'], str(_user['video_link'])))
    if 'recipient' in _user and _user['recipient']:
        telegram_message = telegram_message.replace('__RECIPIENT__', _user['recipient'])
    if 'boat' in _user and _user['boat']:
        telegram_message = telegram_message.replace('__BOAT__', _user['boat'])
        telegram_title = telegram_title.replace('__BOAT__', _user['boat'])
    if 'badge' in _user and _user['badge']:
        telegram_message = telegram_message.replace('__BADGE_NAME__', _user['badge'])
    if 'alert' in _user and _user['alert']:
        telegram_message = telegram_message.replace('__ALERT__', _user['alert'])

    if 'app.url' in app and app['app.url']:
        telegram_message = telegram_message.replace('__APP_URL__', app['app.url'])

    telegram_token = None
    if 'app.telegram_bot_token' in app and app['app.telegram_bot_token']:
        telegram_token = app['app.telegram_bot_token']
    else:
        plpy.error('Error no telegram token defined, check app settings')
        return None
    telegram_chat_id = None
    if 'telegram_chat_id' in _user and _user['telegram_chat_id']:
        telegram_chat_id = _user['telegram_chat_id']
    else:
        plpy.error('Error no telegram user token defined, check user settings')
        return None

    # sendMessage via requests
    headers = {'Content-Type': 'application/json',
            'Proxy-Authorization': 'Basic base64',
            'User-Agent': 'PostgSail',
            'From': 'postgsail@localhost'}
    if 'ua' in _user and _user['ua']:
        headers["User-Agent"] = _user['ua']
        headers["From"] = _user['app.email_from']

    data_dict = {'chat_id': telegram_chat_id,
                'text': telegram_message,
                'parse_mode': 'HTML',
                'disable_notification': False}
    data = json.dumps(data_dict)
    url = f'https://api.telegram.org/bot{telegram_token}/sendMessage'
    r = requests.post(url, data=data, headers=headers, timeout=(60, 60))
    if message_type == 'logbook' and 'logbook_img' in _user and _user['logbook_img'] and 'app.gis_url' in app and app['app.gis_url']:
        # Send gis image logbook
        # https://core.telegram.org/bots/api#sendphoto
        data_dict['photo'] = '{}'.format(clean_url(app['app.gis_url'], str(_user['logbook_img'])))
        del data_dict['text']
        data = json.dumps(data_dict)
        url = f'https://api.telegram.org/bot{telegram_token}/sendPhoto'
        r = requests.post(url, data=data, headers=headers, timeout=(60, 60))
        if r.status_code == 200:
            plpy.notice('Sent telegram photo successfully to [{}]'.format(telegram_chat_id))
        else:
            plpy.warning('Failed to send telegram photo [status={}] [body={}] [url={}]'.format(r.status_code, r.text, data_dict['photo']))
            # warning not error — message already sent, photo is non-critical

    #print(r.text)
    # Return something boolean?
    #plpy.notice('Sent telegram successfully to [{}] [{}]'.format(r.text, r.status_code))
    if r.status_code == 200:
        plpy.notice('Sent telegram successfully to [{}] [{}] [{}]'.format(telegram_chat_id, telegram_title, r.text))
    else:
        plpy.error('Failed to send telegram [status={}] [body={}]'.format(r.status_code, r.text))
    return None
$function$
;

COMMENT ON FUNCTION public.send_telegram_py_fn(text, jsonb, jsonb) IS 'Send a message to a telegram user or group specified on chatId using plpython3u';
-- +goose StatementEnd

-- =============================================================================
-- Antimeridian (±180°) handling for logbook geometry  — OSS
--
-- Root cause
--   api.logbook.trip is a tgeogpoint: distance/speed (length(), speed()) are
--   geodesic and correct across ±180°. Every consumer that casts
--   trajectory(trip)::geometry and works in planar lon/lat is not:
--   a Minerva Reef (178.9°W) → Opua (174.1°E) passage becomes a line from
--   -178.9 to +179 that runs the "long way" round the planet.
--     * web map GeoJSON           → line drawn around the globe
--     * log_view.bbox / bbox_geom → whole-world extent
--     * badges_geom_fn            → ST_Intersects with every sea along ~23°S
--
-- Approach (three representations, one decision rule)
--   antimeridian_shift_needed_fn(g)  true when the [0,360) form of g is
--                                    narrower than the [-180,180] form.
--                                    Greenwich-crossing tracks are untouched.
--   antimeridian_normalize_fn(g)     continuous form (lon may exceed 180) —
--                                    for web maps, bbox, centroid, hull, extent.
--   antimeridian_split_fn(g)         RFC 7946 form, [-180,180], split at ±180 —
--                                    for spatial predicates against world data.
--   antimeridian_frame_center_fn / antimeridian_frame_offset_fn
--                                    choose a common 0° or 180° frame for
--                                    multi-log maps (Fiji/Tonga/NZ cruisers).
--   antimeridian_shift_features_fn   apply shift/offset to a GeoJSON feature
--                                    array (points, 24h legs).
--
--   NOTE: ST_ShiftLongitude is a toggle, not idempotent (x<0 → +360, x>180 → -360).
--   Apply it once, to raw [-180,180] data only.
--
-- Not changed on purpose
--   GPX/KML exports and export_logbook_metrics_trip_fn keep raw [-180,180]
--   coordinates (GPX 1.1 schema requires lon in [-180,180)).
--   Distance/speed: already geodesic via MobilityDB.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Helpers
-- -----------------------------------------------------------------------------
-- +goose StatementBegin
CREATE OR REPLACE FUNCTION public.antimeridian_shift_needed_fn(_geom public.geometry)
RETURNS boolean
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE
SET search_path TO 'public', 'pg_catalog'
AS $$
    SELECT CASE
        WHEN public.ST_IsEmpty(_geom) THEN false
        -- A set no wider than 180° can never be narrower in [0,360): skip the copy.
        WHEN public.ST_XMax(_geom) - public.ST_XMin(_geom) <= 180 THEN false
        ELSE (SELECT public.ST_XMax(s) - public.ST_XMin(s)
                FROM (SELECT public.ST_ShiftLongitude(_geom) AS s) x)
             < public.ST_XMax(_geom) - public.ST_XMin(_geom)
    END;
$$;
-- +goose StatementEnd
COMMENT ON FUNCTION public.antimeridian_shift_needed_fn(public.geometry) IS
'True when a lon/lat geometry is more compact in [0,360) than in [-180,180], i.e. it straddles the antimeridian rather than Greenwich. Input must be raw [-180,180] data.';

-- +goose StatementBegin
CREATE OR REPLACE FUNCTION public.antimeridian_normalize_fn(_geom public.geometry)
RETURNS public.geometry
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE
SET search_path TO 'public', 'pg_catalog'
AS $$
    SELECT CASE WHEN public.antimeridian_shift_needed_fn(_geom)
                THEN public.ST_ShiftLongitude(_geom)
                ELSE _geom
           END;
$$;
-- +goose StatementEnd
COMMENT ON FUNCTION public.antimeridian_normalize_fn(public.geometry) IS
'Continuous representation of a lon/lat geometry: unchanged unless it straddles ±180°, then shifted to [0,360). Use for display (Leaflet/MapLibre/OpenLayers draw lon > 180 contiguously), bbox, centroid, hull, extent. Not RFC 7946 compliant when shifted.';

-- +goose StatementBegin
CREATE OR REPLACE FUNCTION public.antimeridian_split_fn(_geom public.geometry)
RETURNS public.geometry
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE
SET search_path TO 'public', 'pg_catalog'
AS $$
    SELECT CASE WHEN public.antimeridian_shift_needed_fn(_geom)
                -- make continuous in [0,360), cut at 180 and move the east part back by -360
                THEN public.ST_WrapX(public.ST_ShiftLongitude(_geom), 180, -360)
                ELSE _geom
           END;
$$;
-- +goose StatementEnd
COMMENT ON FUNCTION public.antimeridian_split_fn(public.geometry) IS
'RFC 7946 §3.1.9 representation: coordinates in [-180,180], lines split at the antimeridian into a Multi*. Use for planar predicates (ST_Intersects) against world datasets such as ne_10m_geography_marine_polys.';

-- +goose StatementBegin
CREATE OR REPLACE FUNCTION public.antimeridian_frame_offset_fn(_geom public.geometry, _center double precision)
RETURNS double precision
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE
SET search_path TO 'public', 'pg_catalog'
AS $$
    -- Multiple of 360 that moves the bbox centre of _geom into [_center-180, _center+180)
    SELECT -360.0 * floor(((public.ST_XMin(_geom) + public.ST_XMax(_geom)) / 2.0 - _center + 180.0) / 360.0);
$$;
-- +goose StatementEnd
COMMENT ON FUNCTION public.antimeridian_frame_offset_fn(public.geometry, double precision) IS
'X offset (multiple of 360) placing the bbox centre of a (normalized) geometry inside the frame [center-180, center+180).';

-- +goose StatementBegin
CREATE OR REPLACE FUNCTION public.antimeridian_frame_center_fn(_geoms public.geometry[])
RETURNS double precision
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE
SET search_path TO 'public', 'pg_catalog'
AS $$
    -- _geoms: already normalized (continuous) geometries, e.g. one per log.
    -- Returns 0 (Greenwich-centred) or 180 (Pacific-centred), whichever gives
    -- the narrower overall extent once each geometry is moved into the frame.
    SELECT v.ctr
    FROM (VALUES (0::double precision), (180::double precision)) AS v(ctr)
    CROSS JOIN LATERAL (
        SELECT max(public.ST_XMax(u.g) + o.off) - min(public.ST_XMin(u.g) + o.off) AS width
        FROM unnest(_geoms) AS u(g)
        CROSS JOIN LATERAL (SELECT public.antimeridian_frame_offset_fn(u.g, v.ctr) AS off) o
        WHERE u.g IS NOT NULL AND NOT public.ST_IsEmpty(u.g)
    ) w
    ORDER BY w.width ASC NULLS LAST, v.ctr ASC
    LIMIT 1;
$$;
-- +goose StatementEnd
COMMENT ON FUNCTION public.antimeridian_frame_center_fn(public.geometry[]) IS
'Pick a common display frame (0 or 180) for a set of normalized geometries so that a Pacific cruiser''s logs (Fiji/Tonga/NZ) render side by side instead of at opposite map edges.';

-- +goose StatementBegin
CREATE OR REPLACE FUNCTION public.antimeridian_shift_features_fn(
    _features jsonb,
    _shift    boolean          DEFAULT true,
    _offset   double precision DEFAULT 0)
RETURNS jsonb
LANGUAGE sql IMMUTABLE PARALLEL SAFE
SET search_path TO 'public', 'pg_catalog'
AS $$
    SELECT CASE
        WHEN _features IS NULL
          OR jsonb_typeof(_features) <> 'array'
          OR (NOT COALESCE(_shift, false) AND COALESCE(_offset, 0) = 0)
            THEN _features
        ELSE COALESCE((
            SELECT jsonb_agg(
                     CASE WHEN jsonb_typeof(e.feat->'geometry') = 'object' THEN
                         jsonb_set(e.feat, '{geometry}',
                             public.ST_AsGeoJSON(
                                 public.ST_Translate(
                                     CASE WHEN _shift
                                          THEN public.ST_ShiftLongitude(public.ST_GeomFromGeoJSON(e.feat->'geometry'))
                                          ELSE public.ST_GeomFromGeoJSON(e.feat->'geometry')
                                     END,
                                     COALESCE(_offset, 0), 0))::jsonb)
                     ELSE e.feat
                     END
                     ORDER BY e.ord)
            FROM jsonb_array_elements(_features) WITH ORDINALITY AS e(feat, ord)
        ), '[]'::jsonb)
    END;
$$;
-- +goose StatementEnd
COMMENT ON FUNCTION public.antimeridian_shift_features_fn(jsonb, boolean, double precision) IS
'Apply ST_ShiftLongitude (when _shift) then an X offset to every geometry of a GeoJSON Feature array. Properties untouched. Call once per feature set: ST_ShiftLongitude toggles.';

-- -----------------------------------------------------------------------------
-- Badges: intersect sea areas with the split (RFC 7946) track
-- -----------------------------------------------------------------------------
-- +goose StatementBegin
CREATE OR REPLACE FUNCTION public.badges_geom_fn(logbook_id integer, logbook_time text) RETURNS void
    LANGUAGE plpgsql
    AS $$
    DECLARE
        _badges jsonb;
        _exist BOOLEAN := false;
        badge text;
        marine_rec record;
        user_settings jsonb;
        badge_tmp text;
    begin
        -- Tropical & Alaska zone manually add into ne_10m_geography_marine_polys
        -- Check if each geographic marine zone exist as a badge
        -- antimeridian_split_fn: a track crossing ±180° is cut into a MultiLineString
        -- in [-180,180] instead of a planar line spanning the whole globe.
        FOR marine_rec IN
            WITH log AS (
                    SELECT public.antimeridian_split_fn(trajectory(l.trip)::geometry) AS track_geom
                        FROM api.logbook l
                        WHERE l.id = logbook_id AND vessel_id = current_setting('vessel.id', false)
                    )
            SELECT DISTINCT name FROM log, public.ne_10m_geography_marine_polys
                WHERE ST_Intersects(
                        ST_SetSRID(geom,4326),
                        log.track_geom
                    )
        LOOP
            SELECT jsonb_extract_path(a.preferences, 'badges', marine_rec.name) IS NOT NULL INTO _exist FROM auth.accounts a WHERE a.email = current_setting('user.email', false);
            if _exist is false then
                -- Create badge
                badge := '{"' || marine_rec.name || '": {"log": '|| logbook_id ||', "date":"' || logbook_time || '"}}';
                -- Get existing badges
                SELECT preferences->'badges' INTO _badges FROM auth.accounts a WHERE a.email = current_setting('user.email', false);
                -- Merge badges
                SELECT public.jsonb_recursive_merge(badge::jsonb, _badges::jsonb) INTO badge;
                -- Update badges for user
                PERFORM api.update_user_preferences_fn('{badges}'::TEXT, badge::TEXT);
                -- Gather user settings
                badge_tmp := '{"badge": "' || marine_rec.name || '"}';
                user_settings := get_user_settings_from_vesselid_fn(current_setting('vessel.id', false));
                SELECT user_settings::JSONB || badge_tmp::JSONB INTO user_settings;
                -- Send notification
                PERFORM send_notification_fn('new_badge'::TEXT, user_settings::JSONB);
            end if;
        END LOOP;
    END;
$$;
-- +goose StatementEnd
COMMENT ON FUNCTION public.badges_geom_fn(logbook_id integer, logbook_time text) IS 'check geometry logbook for new badges, eg: Tropic, Alaska, Geographic zone. Track is split at the antimeridian (antimeridian_split_fn) before ST_Intersects.';

-- -----------------------------------------------------------------------------
-- Single log GeoJSON (log page, timelapse): one frame for line, points, 24h legs
-- -----------------------------------------------------------------------------
-- +goose StatementBegin
CREATE OR REPLACE FUNCTION api.export_logbook_geojson_trip_fn(_id integer) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
DECLARE
    logbook_rec RECORD;
    log_geojson JSONB;
    log_legs_geojson JSONB := '{}'::JSONB;
    metrics_geojson JSONB;
    first_feature_obj JSONB;
    second_feature_note JSONB;
    last_feature_note JSONB;
    _features JSONB;
BEGIN
    SET search_path TO public, api;
    -- Validate input
    IF _id IS NULL OR _id < 1 THEN
        RAISE WARNING '-> export_logbook_geojson_trip_fn invalid input %', _id;
        RETURN NULL;
    END IF;
    -- Fetch the processed logbook data.
    SELECT id, name, distance, duration, avg_speed, max_speed, max_wind_speed, extra->>'avg_wind_speed' AS avg_wind_speed,
           _from, _to, _from_time, _to_time, _from_moorage_id, _to_moorage_id, notes,
           public.trajectory(trip) AS trajectory,
           public.timestamps(trip) AS times
    INTO logbook_rec
    FROM api.logbook
    WHERE id = _id;
    -- Create JSON notes for feature properties
    first_feature_obj := jsonb_build_object('trip', jsonb_build_object('name', logbook_rec.name, 'duration', logbook_rec.duration, 'distance', logbook_rec.distance));
    second_feature_note := jsonb_build_object('notes', COALESCE(logbook_rec._from, ''));
    last_feature_note := jsonb_build_object('notes', COALESCE(logbook_rec._to, ''));
    -- GeoJSON Feature for Logbook linestring
    SELECT public.ST_AsGeoJSON(logbook_rec.*)::jsonb INTO log_geojson;
    -- GeoJSON Feature Logbook split log into 24h linestring if larger than 24h
    IF logbook_rec.duration > interval '24 hours' THEN
        log_legs_geojson := public.split_logbook_by24h_geojson_fn(logbook_rec.id);
    END IF;
    -- GeoJSON Features for Metrics Points
    SELECT jsonb_agg(public.ST_AsGeoJSON(t.*)::jsonb) INTO metrics_geojson
    FROM ( -- Extract points from trip and their corresponding metrics
        SELECT
            geometry(getvalue(points.point)) AS point_geometry,
            getTimestamp(points.point) AS time,
            valueAtTimestamp(points.trip_cog, getTimestamp(points.point)) AS courseovergroundtrue,
            valueAtTimestamp(points.trip_sog, getTimestamp(points.point)) AS speedoverground,
            valueAtTimestamp(points.trip_aws, getTimestamp(points.point)) AS windspeedapparent,
            valueAtTimestamp(points.trip_awa, getTimestamp(points.point)) AS windangleapparent,
            valueAtTimestamp(points.trip_tws, getTimestamp(points.point)) AS truewindspeed,
            valueAtTimestamp(points.trip_twd, getTimestamp(points.point)) AS truewinddirection,
            valueAtTimestamp(points.trip_notes, getTimestamp(points.point)) AS notes,
            valueAtTimestamp(points.trip_status, getTimestamp(points.point)) AS status,
            valueAtTimestamp(points.trip_depth, getTimestamp(points.point)) AS depth,
            valueAtTimestamp(points.trip_batt_charge, getTimestamp(points.point)) AS stateofcharge,
            valueAtTimestamp(points.trip_batt_voltage, getTimestamp(points.point)) AS voltage,
            valueAtTimestamp(points.trip_temp_water, getTimestamp(points.point)) AS watertemperature,
            valueAtTimestamp(points.trip_temp_out, getTimestamp(points.point)) AS outsidetemperature,
            valueAtTimestamp(points.trip_pres_out, getTimestamp(points.point)) AS outsidepressure,
            valueAtTimestamp(points.trip_hum_out, getTimestamp(points.point)) AS outsidehumidity,
            valueAtTimestamp(points.trip_solar_voltage, getTimestamp(points.point)) AS solarvoltage,
            valueAtTimestamp(points.trip_solar_power, getTimestamp(points.point)) AS solarpower,
            valueAtTimestamp(points.trip_tank_level, getTimestamp(points.point)) AS tanklevel,
            valueAtTimestamp(points.trip_heading, getTimestamp(points.point)) AS heading
        FROM (
            SELECT unnest(instants(trip)) AS point,
                    trip_cog,
                    trip_sog,
                    trip_aws,
                    trip_awa,
                    trip_tws,
                    trip_twd,
                    trip_notes,
                    trip_status,
                    trip_depth,
                    trip_batt_charge,
                    trip_batt_voltage,
                    trip_temp_water,
                    trip_temp_out,
                    trip_pres_out,
                    trip_hum_out,
                    trip_solar_voltage,
                    trip_solar_power,
                    trip_tank_level,
                    trip_heading
            FROM api.logbook
            WHERE id = _id
                AND trip IS NOT NULL
        ) AS points
    ) AS t;
    -- Update the properties of the first feature
    metrics_geojson := jsonb_set(
        metrics_geojson,
        '{0, properties}',
        (metrics_geojson->0->'properties' || first_feature_obj)::jsonb,
        true
    );
    -- Update the properties of the third feature
    metrics_geojson := jsonb_set(
        metrics_geojson,
        '{1, properties}',
        CASE
            WHEN (metrics_geojson->1->'properties'->>'notes') = '' THEN
                (metrics_geojson->1->'properties' || second_feature_note)::jsonb
            ELSE
                metrics_geojson->1->'properties'
        END,
        true
    );
    -- Update the properties of the last feature
    metrics_geojson := jsonb_set(
        metrics_geojson,
        '{-1, properties}',
        CASE
            WHEN (metrics_geojson->-1->'properties'->>'notes') = '' THEN
                (metrics_geojson->-1->'properties' || last_feature_note)::jsonb
            ELSE
                metrics_geojson->-1->'properties'
        END,
        true
    );
    -- Combine Logbook and Metrics GeoJSON and the log legs FeatureCollection
    _features := log_geojson || COALESCE(metrics_geojson, '[]'::jsonb) || COALESCE(log_legs_geojson->'features', '[]'::jsonb);
    -- Antimeridian: when the track straddles ±180°, shift every feature (line,
    -- points, 24h legs) to [0,360) together so the map draws them contiguously.
    IF public.antimeridian_shift_needed_fn(logbook_rec.trajectory::public.geometry) THEN
        _features := public.antimeridian_shift_features_fn(_features, true, 0);
    END IF;
    RETURN jsonb_build_object('type', 'FeatureCollection', 'features', _features);
END;
$$;
-- +goose StatementEnd
COMMENT ON FUNCTION api.export_logbook_geojson_trip_fn(_id integer) IS 'Export a log trip entry to GEOJSON format with custom properties for timelapse replay. Antimeridian-crossing logs are returned in a continuous [0,360) frame.';

-- -----------------------------------------------------------------------------
-- Multi-log line export: per-log continuity + common Pacific/Greenwich frame
-- -----------------------------------------------------------------------------
-- +goose StatementBegin
CREATE OR REPLACE FUNCTION api.export_logbooks_geojson_linestring_trips_fn(start_log integer DEFAULT NULL::integer, end_log integer DEFAULT NULL::integer, start_date text DEFAULT NULL::text, end_date text DEFAULT NULL::text, OUT geojson jsonb) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Normalize start and end values
    IF start_log IS NOT NULL AND end_log IS NULL THEN end_log := start_log; END IF;
    IF start_date IS NOT NULL AND end_date IS NULL THEN end_date := start_date; END IF;
    WITH logbook_data AS (
        -- get the logbook geometry and metadata, an array for each log
        SELECT id, name,
            starttimestamp(trip),
            endtimestamp(trip),
            avg_speed, -- avg speed in knots
            max_speed, -- max speed in knots
            duration(trip),
            (length(trip)/1852)::NUMERIC(6,2) as distance, -- in Nautical Miles
            maxValue(trip_sog) as max_sog, -- SOG
            maxValue(trip_aws) as max_aws, -- Wind Speed Apparent
            maxValue(trip_awa) as max_awa, -- Wind Angle Apparent
            maxValue(trip_tws) as max_tws, -- Wind Speed
            maxValue(trip_twd) as max_twd, -- Wind Direction
            maxValue(trip_depth) as max_depth, -- Depth
            maxValue(trip_temp_water) as max_temp_water, -- Temperature water
            maxValue(trip_temp_out) as max_temp_out, -- Temperature outside
            maxValue(trip_pres_out) as max_pres_out, -- Pressure outside
            maxValue(trip_hum_out) as max_hum_out, -- Humidity outside
            maxValue(trip_batt_charge) as max_stateofcharge, -- stateofcharge
            maxValue(trip_batt_voltage) as max_voltage, -- voltage
            maxValue(trip_solar_voltage) as max_solar_voltage, -- Solar voltage
            maxValue(trip_solar_power) as max_solar_power, -- Solar power
            maxValue(trip_tank_level) as max_tank_level, -- tank level
            twavg(trip_sog) as avg_sog, -- SOG
            twavg(trip_aws) as avg_aws, -- Wind Speed Apparent
            twavg(trip_awa) as avg_awa, -- Wind Angle Apparent
            twavg(trip_tws) as avg_tws, -- Wind Speed
            twavg(trip_twd) as avg_twd, -- Wind Direction
            twavg(trip_depth) as avg_depth, -- Depth
            twavg(trip_temp_water) as avg_temp_water, -- Temperature water
            twavg(trip_temp_out) as avg_temp_out, -- Temperature outside
            twavg(trip_pres_out) as avg_pres_out, -- Pressure outside
            twavg(trip_hum_out) as avg_hum_out, -- Humidity outside
            twavg(trip_batt_charge) as avg_stateofcharge, -- stateofcharge
            twavg(trip_batt_voltage) as avg_voltage, -- voltage
            twavg(trip_solar_voltage) as avg_solar_voltage, -- Solar voltage
            twavg(trip_solar_power) as avg_solar_power, -- Solar power
            twavg(trip_tank_level) as avg_tank_level, -- tank level
            -- continuous geometry per log (antimeridian-safe)
            public.antimeridian_normalize_fn(trajectory(l.trip)::geometry) as track_geog,
            extra,
            _to_moorage_id,
            _from_moorage_id
        FROM api.logbook l
        WHERE (start_log IS NULL OR l.id >= start_log) AND
              (end_log IS NULL OR l.id <= end_log) AND
              (start_date IS NULL OR l._from_time >= start_date::TIMESTAMPTZ) AND
              (end_date IS NULL OR l._to_time <= end_date::TIMESTAMPTZ + interval '23 hours 59 minutes') AND
              l.trip IS NOT NULL
        ORDER BY l._from_time ASC
    ),
    frame AS (
        -- 0 = Greenwich-centred, 180 = Pacific-centred, whichever is narrower
        SELECT public.antimeridian_frame_center_fn(array_agg(track_geog)) AS ctr
        FROM logbook_data
    )
    -- Create the GeoJSON response; each log is moved by a multiple of 360 into the frame
    SELECT jsonb_build_object(
        'type', 'FeatureCollection',
        'features', jsonb_agg(
            jsonb_set(
                ST_AsGeoJSON(logs.*)::jsonb,
                '{geometry}',
                ST_AsGeoJSON(
                    ST_Translate(logs.track_geog,
                                 COALESCE(public.antimeridian_frame_offset_fn(logs.track_geog, f.ctr), 0), 0)
                )::jsonb)
            ORDER BY logs.starttimestamp))
        INTO geojson
    FROM logbook_data logs
    CROSS JOIN frame f;
END;
$$;
-- +goose StatementEnd
COMMENT ON FUNCTION api.export_logbooks_geojson_linestring_trips_fn(start_log integer, end_log integer, start_date text, end_date text, OUT geojson jsonb) IS 'Generate geojson geometry LineString from trip with the corresponding properties. Antimeridian-safe: each log is continuous and all logs share a 0° or 180° display frame.';

-- -----------------------------------------------------------------------------
-- Multi-log point export (timelapse): points follow their parent log's frame
-- -----------------------------------------------------------------------------
-- +goose StatementBegin
CREATE OR REPLACE FUNCTION api.export_logbooks_geojson_point_trips_fn(start_log integer DEFAULT NULL::integer, end_log integer DEFAULT NULL::integer, start_date text DEFAULT NULL::text, end_date text DEFAULT NULL::text, OUT geojson jsonb) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Normalize start and end values
    IF start_log IS NOT NULL AND end_log IS NULL THEN end_log := start_log; END IF;
    IF start_date IS NOT NULL AND end_date IS NULL THEN end_date := start_date; END IF;
    WITH logbook_data AS (
        -- get the logbook data, an array for each log
        SELECT l._from_time,
               api.export_logbook_metrics_trip_fn(l.id) AS log_geojson,
               trajectory(l.trip)::geometry AS track
        FROM api.logbook l
        WHERE (start_log IS NULL OR l.id >= start_log) AND
              (end_log IS NULL OR l.id <= end_log) AND
              (start_date IS NULL OR l._from_time >= start_date::TIMESTAMPTZ) AND
              (end_date IS NULL OR l._to_time <= end_date::TIMESTAMPTZ + interval '23 hours 59 minutes') AND
              l.trip IS NOT NULL
    ),
    per_log AS (
        SELECT d._from_time,
               d.log_geojson,
               public.antimeridian_shift_needed_fn(d.track) AS shift,
               public.antimeridian_normalize_fn(d.track)   AS track_norm
        FROM logbook_data d
    ),
    frame AS (
        SELECT public.antimeridian_frame_center_fn(array_agg(track_norm)) AS ctr FROM per_log
    )
    -- Create the GeoJSON response
    SELECT jsonb_build_object(
        'type', 'FeatureCollection',
        'features', jsonb_agg(e.feature_element ORDER BY p._from_time, e.ord)) INTO geojson
        FROM per_log p
        CROSS JOIN frame f
        CROSS JOIN LATERAL jsonb_array_elements(
            public.antimeridian_shift_features_fn(
                p.log_geojson,
                COALESCE(p.shift, false),
                COALESCE(public.antimeridian_frame_offset_fn(p.track_norm, f.ctr), 0))
        ) WITH ORDINALITY AS e(feature_element, ord); -- Flatten the arrays and create a GeoJSON FeatureCollection
END;
$$;
-- +goose StatementEnd
COMMENT ON FUNCTION api.export_logbooks_geojson_point_trips_fn(start_log integer, end_log integer, start_date text, end_date text, OUT geojson jsonb) IS 'Export all selected logs into a geojson `trip` to a geojson as points including properties. Antimeridian-safe: points share the frame of their log line (see export_logbooks_geojson_linestring_trips_fn).';

-- -----------------------------------------------------------------------------
-- log_view: bbox / bbox_geom from the continuous geometry (fitBounds)
-- -----------------------------------------------------------------------------
-- +goose StatementBegin
CREATE OR REPLACE VIEW api.log_view WITH (security_invoker='true', security_barrier='true') AS
 SELECT l.id,
    l.vessel_id,
    l.name,
    l._from AS "from",
    l._from_time AS started,
    l._to AS "to",
    l._to_time AS ended,
    l.distance,
    l.duration,
    l.notes,
    api.export_logbook_geojson_trip_fn(l.id) AS geojson,
    l.avg_speed,
    l.max_speed,
    l.max_wind_speed,
    (l.extra - 'polar'::text) AS extra,
    l._from_moorage_id AS from_moorage_id,
    l._to_moorage_id AS to_moorage_id,
    (l.extra -> 'polar'::text) AS polar,
    (l.user_data -> 'images'::text) AS images,
    (l.user_data -> 'tags'::text) AS tags,
    (l.user_data -> 'observations'::text) AS observations,
        CASE
            WHEN (jsonb_array_length((l.user_data -> 'images'::text)) > 0) THEN true
            ELSE false
        END AS has_images,
        CASE
            WHEN (t.track IS NOT NULL) THEN public.st_envelope(t.track)
            ELSE NULL::public.geometry
        END AS bbox_geom,
        CASE
            WHEN (t.track IS NOT NULL) THEN ARRAY[public.st_xmin((t.track)::public.box3d), public.st_ymin((t.track)::public.box3d), public.st_xmax((t.track)::public.box3d), public.st_ymax((t.track)::public.box3d)]
            ELSE NULL::double precision[]
        END AS bbox
   FROM api.logbook l
   CROSS JOIN LATERAL (
        SELECT public.antimeridian_normalize_fn((public.trajectory(l.trip))::public.geometry) AS track
   ) t
  WHERE ((l._to_time IS NOT NULL) AND (l.trip IS NOT NULL))
  ORDER BY l._from_time DESC;
-- +goose StatementEnd
COMMENT ON VIEW api.log_view IS 'Log web view — includes bbox (WGS84 [W,S,E,N] array) and bbox_geom polygon from MobilityDB trajectory. For antimeridian-crossing logs the bbox is continuous: E may exceed 180 (e.g. [174.1,-35.3,181.1,-23.6]), which Leaflet fitBounds handles.';

-- +goose StatementBegin
-- Refresh permissions user_role
GRANT SELECT ON ALL TABLES IN SCHEMA api TO user_role;
GRANT SELECT ON ALL TABLES IN SCHEMA auth TO user_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO user_role;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA api TO user_role;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO user_role;
-- Refresh permissions bot_role
GRANT SELECT ON ALL TABLES IN SCHEMA api TO bot_role;
GRANT SELECT ON ALL TABLES IN SCHEMA auth TO bot_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO bot_role;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA api TO bot_role;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO bot_role;
-- Refresh permissions grafana
GRANT SELECT ON ALL TABLES IN SCHEMA api TO grafana;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA api TO grafana;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO grafana;
-- Refresh permissions api_anonymous
GRANT SELECT ON ALL TABLES IN SCHEMA api TO api_anonymous;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO api_anonymous;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA api TO api_anonymous;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO api_anonymous;

REVOKE EXECUTE ON FUNCTION api.settings_fn FROM PUBLIC;
GRANT EXECUTE ON FUNCTION api.settings_fn TO user_role;

-- Restrict app_settings access to sql users
REVOKE SELECT ON public.app_settings FROM grafana;
REVOKE SELECT ON public.app_settings FROM scheduler;
REVOKE SELECT ON public.app_settings FROM bot_role;
-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin
-- Restore the previous definitions from baseline_schema.sql (badges_geom_fn,
-- export_logbook_geojson_trip_fn, export_logbooks_geojson_*_trips_fn, log_view),
-- then:
-- DROP FUNCTION IF EXISTS public.antimeridian_shift_features_fn(jsonb, boolean, double precision);
-- DROP FUNCTION IF EXISTS public.antimeridian_frame_center_fn(public.geometry[]);
-- DROP FUNCTION IF EXISTS public.antimeridian_frame_offset_fn(public.geometry, double precision);
-- DROP FUNCTION IF EXISTS public.antimeridian_split_fn(public.geometry);
-- DROP FUNCTION IF EXISTS public.antimeridian_normalize_fn(public.geometry);
-- DROP FUNCTION IF EXISTS public.antimeridian_shift_needed_fn(public.geometry);
-- +goose StatementEnd
