import { createI18nApi, declareComponentKeys } from "i18nifty";
export { declareComponentKeys };

//List the languages you with to support
export const languages = ["en", "fr", "es", "de"] as const;

//If the user's browser language doesn't match any 
//of the languages above specify the language to fallback to:  
export const fallbackLanguage = "en";

export type Language = typeof languages[number];

export type LocalizedString = Parameters<typeof resolveLocalizedString>[0];

export const { 
	useTranslation, 
	resolveLocalizedString, 
	useLang, 
	$lang,
	useResolveLocalizedString,
	/** For use outside of React */
	getTranslation 
} = createI18nApi<
    | typeof import ("pages/Home").i18n
    | typeof import ("pages/PageExample").i18n
    | typeof import ("App/Header").i18n
		| typeof import ("App/Footer").i18n
		| typeof import ("pages/FourOFour").i18n
>()(
    { languages, fallbackLanguage },
    {
        "en": {
					"FourOhFour": {
						"not found": "Page not found"
					},
					"Header": {
						"headerTitle": "PostgSail",
						"link1label": "Example page",
						"link2label": "GitHub",
						"link3label": "Documentation"
					},
					"Footer": {
						"license": "License Apache",
						"link1label": "Example page",
						"link2label": "GitHub",
						"link3label": "Documentation"
					},
					"Home": {
						"heroTitle": "Your logbook writes itself.",
						"heroSubtitle": "PostgSail turns your boat's Signal K data into a complete record — every trip, stay and moorage, captured as it happens. No start button, no stop button, nothing to remember. Trusted by 500+ sailors, with 14,000+ logged voyages, 16,000+ stays and 7,500+ moorages worldwide.",
						"articleButtonLabel": "Try PostgSail now, it is free",
						"card1Title": "Open Source",
						"card2Title": "Join the community",
						"card3Title": "Make it your own",
						"card1Paragraph": `All the code is open-source on GitHub — self-host it yourself, or see exactly how your data is handled.`,
						"card2Paragraph": `Get support, share feedback, and talk with other sailors and the maintainers on Discord.`,
						"card3Paragraph": `Build custom Grafana dashboards for your vessel's telemetry — visualize exactly what matters to you.`,
						"articleTitle": "Timelapse 2D/3D",
						"articleBody": `- Watch your real-time or historical track(s) as an animated timelapse

- Select a single voyage or a date range spanning multiple trips

- Sharable! Keep tracks private or share them with friends and family
						`,
						"article2Title": "Boat Monitoring",
						"article2Body": `- Check on your vessel from anywhere in the world, in real time

- Monitor wind, depth, barometer, temperatures and more

- Review historical (up to 7 days) telemetry

- View power and battery status

- Get notified automatically the moment your boat goes offline, stops sending data, or reports a rejected reading — via Telegram, Pushover, or email`,
						"article2ButtonLabel": "Explore monitoring",
						"article3Title": "Automated Logging",
						"article3Body": `- Fully automatic. No app to start, no button to press

- Auto-identifies and names your start and stop positions

- Records duration, distance, average and max boat and wind speeds

- Add your own voyage notes or details in a free-text box

- Upon voyage completion, PostgSail automatically emails your trip log and adds it to your stats`,
						"article3ButtonLabel": "View a sample logbook",
						"article4Title": "Ask your boat a question",
						"article4Body": `- PostgSail ships a dedicated MCP (Model Context Protocol) server

- Claude, ChatGPT, and Le Chat can read your logbooks, moorages, and live monitoring status directly

- Ask "how's my boat doing?" or "where did I anchor last summer?" and get a real, data-backed answer

- Read-only, and scoped to your own vessel`,
						"article4ButtonLabel": "Connect your AI assistant",
						"projectCardTitle1": "ROUTE SHARING",
						"projectCardTitle2": "AUTO logging",
						"projectCardTitle3": "boat monitoring",
						"projectCardTitle4": "STATS & Maps",
						"projectCardSubtitle1": "Want to share your real-time location and data with your friends and family? Its easy to toggle on and share a private link with your track and current location mapped & historical track, boat and wind speeds.",
						"projectCardSubtitle2": "Never start (or forget to) start your tracking app again. PostgSail knows when you leave the dock and starts to log your trip automatically. Stats include location names, duration, speed, distance, wind and more. ",
						"projectCardSubtitle3": "Check in on your vessel from anywhere in the world in real-time. Reporting includes temperatures, depth, wind, humidity, location, voltage and many more options if your boat is sensor equipped. ",
						"projectCardSubtitle4": "See all your voyages in a single shot or map. Filter by date, type of moorages and more to see some incredible stats!",
						"checkListHeading": "Amazing features, all automated",
						"checkListElementTitle1": "Timelapse",
						"checkListElementTitle2": "Boat Monitoring",
						"checkListElementTitle3": "Automated Logging",
						"checkListElementTitle4": "Realtime Route Sharing",
						"checkListElementTitle5": "Stats and Maps",
						"checkListElementTitle6": "AI Agent Access",
						"checkListElementTitle7": "Telegram bot",
						"checkListElementTitle8": "Export",
						"checkListElementTitle9": "Polar performance",
						"checkListElementTitle10": "Multi-vessel support",
						"checkListElementTitle11": "Self-hosted or Cloud",
						"checkListElementDescription1": "Timelapse your track. Replay your trips on a interactive map with all weather condition.",
						"checkListElementDescription2": "Real-time alerts the moment your boat goes offline, stops sending data, or reports a bad reading — via Telegram, Pushover, or email.",
						"checkListElementDescription3": "Log your trips automatically — no app to start, no button to press.",
						"checkListElementDescription4": "Share your live position and track with friends and family via a private link.",
						"checkListElementDescription5": "Track your stats. Awesome statistics and graphs. Beautiful maps.",
						"checkListElementDescription6": "Ask Claude, ChatGPT, or Le Chat about your logbooks and vessel status via the PostgSail MCP server.",
						"checkListElementDescription7": "Get notifications and check your boat's status via Telegram.",
						"checkListElementDescription8": "Export to CSV, GPX, GeoJSON, KML and download your logs.",
						"checkListElementDescription9": "Generate performance information based on a polar diagram.",
						"checkListElementDescription10": "Manage more than one boat from a single account, and switch between them anytime.",
						"checkListElementDescription11": "Run the same open-source core yourself with Docker or Kubernetes, or let us host it for you.",
					},
					"PageExample": {
						"articleTitle": "Article title",
						"articleBody": `Am finished rejoiced drawings so he 
							elegance. Set lose dear upon had two its what seen. 
							Held she sir how know what such whom. 
							Esteem put uneasy set piqued son depend her others. 
							Two dear held mrs feet view her old fine. Bore can 
							led than how has rank. Discovery any extensive has 
							commanded direction. Short at front which blind as. 
							Ye as procuring unwilling principle by.`,
						"articleButtonLabel": "Article button label",
						"article2Title": "Article title",
						"article2Body": `Am finished rejoiced drawings so he 
							elegance. Set lose dear upon had two its what seen. 
							Held she sir how know what such whom. 
							Esteem put uneasy set piqued son depend her others. 
							Two dear held mrs feet view her old fine. Bore can 
							led than how has rank. Discovery any extensive has 
							commanded direction. Short at front which blind as. 
							Ye as procuring unwilling principle by.`,
						"article2ButtonLabel": "Article button label",
						"article3Title": "Article title",
						"article3Body": `Am finished rejoiced drawings so he 
							elegance. Set lose dear upon had two its what seen. 
							Held she sir how know what such whom. 
							Esteem put uneasy set piqued son depend her others. 
							Two dear held mrs feet view her old fine. Bore can 
							led than how has rank. Discovery any extensive has 
							commanded direction. Short at front which blind as. 
							Ye as procuring unwilling principle by.`,
						"article3ButtonLabel": "Article button label",
						"projectCardTitle1": "Live route sharing",
						"projectCardTitle2": "Auto logging",
						"projectCardTitle3": "Boat monitoring",
						"projectCardTitle4": "Stats & Maps",
						"projectCardSubtitle1": "Want to share your real-time location and data with your friends and family? Its easy to toggle on and share a private link with your track and current location mapped & historical track, boat and wind speeds.",
						"projectCardSubtitle2": "Never start (or forget to) start your tracking app again. PostgSail knows when you leave the dock and starts to log your trip automatically. Stats include location names, duration, speed, distance, wind and more. ",
						"projectCardSubtitle3": "Check in on your vessel from anywhere in the world in real-time. Reporting includes temperatures, depth, wind, humidity, location, voltage and many more options if your boat is sensor equipped. ",
						"projectCardSubtitle4": "See all your voyages in a single shot or map. Filter by date, type of moorages and more to see some incredible stats!",
						"checkListHeading": "Features",
						"checkListElementTitle1": "Timelapse",
						"checkListElementTitle2": "Boat Monitoring",
						"checkListElementTitle3": "Automated Logging",
						"checkListElementTitle4": "Realtime Route Sharing",
						"checkListElementTitle5": "Stats and Maps",
						"checkListElementTitle6": "AI/ML",
						"checkListElementDescription1": "Timelapse your track. Replay your trips on a interactive map with all weather condition.",
						"checkListElementDescription2": "Monitor your boat.",
						"checkListElementDescription3": "Log your trips.",
						"checkListElementDescription4": "Go social",
						"checkListElementDescription5": "Track your stats.",
						"checkListElementDescription6": "Predictive failure.",
					}
        },
		/* spell-checker: disable */
		"fr": {
			"FourOhFour": {
				"not found": "Page non trouvée"
			},
			"Header": {
				"headerTitle": "PostgSail",
				"link1label": "Page d'exemple",
				"link2label": "GitHub",
				"link3label": "Documentation"
			},
			"Footer": {
				"license": "Licence Apache",
				"link1label": "Page d'exemple",
				"link2label": "GitHub",
				"link3label": "Documentation"
			},
			"Home": {
				"heroTitle": "Votre livre de bord s'écrit tout seul.",
				"heroSubtitle": "PostgSail transforme les données Signal K de votre bateau en un historique complet : chaque navigation, chaque escale, chaque mouillage, enregistrés au fil de l'eau. Pas de bouton départ, pas de bouton arrêt, rien à gérer. Déjà adopté par plus de 500 navigateurs, avec plus de 14 000 navigations, 16 000 escales et 7 500 mouillages dans le monde.",
				"articleButtonLabel": "Essayez PostgSail gratuitement",
				"card1Title": "Open Source",
				"card2Title": "Rejoignez la communauté",
				"card3Title": "Personnalisez",
				"card1Paragraph": `Tout le code est open-source sur GitHub — hébergez-le vous-même, ou consultez exactement comment vos données sont traitées.`,
				"card2Paragraph": `Obtenez de l'aide, partagez vos retours et échangez avec d'autres navigateurs et les mainteneurs sur Discord.`,
				"card3Paragraph": `Créez des tableaux de bord Grafana personnalisés pour la télémétrie de votre bateau.`,
				"articleTitle": "Timelapse 2D/3D",
				"articleBody": `- Visualisez votre trace en temps réel ou historique sous forme de timelapse animé

- Sélectionnez une sortie ou une plage de dates couvrant plusieurs sorties

- Partageable ! Gardez vos traces privées ou partagez-les avec vos proches
				`,
				"article2Title": "Surveillance du bateau",
				"article2Body": `- Consultez votre bateau depuis n'importe où dans le monde, en temps réel

- Surveillez le vent, la profondeur, le baromètre, les températures et plus encore

- Consultez l'historique de la télémétrie (jusqu'à 7 jours)

- Visualisez l'état de la batterie et de l'alimentation

- Soyez alerté automatiquement dès que votre bateau passe hors ligne, cesse d'envoyer des données, ou signale une lecture rejetée — par Telegram, Pushover ou e-mail`,
				"article2ButtonLabel": "Découvrir la surveillance",
				"article3Title": "Journal de bord automatique",
				"article3Body": `- Entièrement automatique. Aucune application à lancer, aucun bouton à presser

- Identifie et nomme automatiquement vos points de départ et d'arrivée

- Enregistre la durée, la distance et les vitesses moyenne/maximale du bateau et du vent

- Ajoutez vos propres notes de sortie dans un champ de texte libre

- Chaque sortie terminée est ajoutée automatiquement à votre journal de bord et à vos statistiques`,
				"article3ButtonLabel": "Voir un exemple de journal de bord",
				"article4Title": "Posez une question à votre bateau",
				"article4Body": `- PostgSail intègre un serveur MCP (Model Context Protocol) dédié

- Claude, ChatGPT et Le Chat peuvent consulter directement vos journaux de bord, mouillages et l'état de surveillance en direct

- Demandez « comment va mon bateau ? » ou « où ai-je mouillé l'été dernier ? » et obtenez une réponse réelle, basée sur vos données

- Accès en lecture seule, limité à votre propre bateau`,
				"article4ButtonLabel": "Connecter votre assistant IA",
				"projectCardTitle1": "PARTAGE D'ITINÉRAIRE",
				"projectCardTitle2": "JOURNAL AUTO",
				"projectCardTitle3": "SURVEILLANCE DU BATEAU",
				"projectCardTitle4": "STATS & CARTES",
				"projectCardSubtitle1": "Vous voulez partager votre position et vos données en temps réel avec vos proches ? Activez simplement le partage d'un lien privé avec votre trace, votre position actuelle, l'historique et les vitesses du bateau et du vent.",
				"projectCardSubtitle2": "Ne lancez (ou n'oubliez) plus jamais votre application de suivi. PostgSail détecte quand vous quittez le port et commence à enregistrer votre sortie automatiquement. Les statistiques incluent les noms de lieux, la durée, la vitesse, la distance, le vent et plus encore.",
				"projectCardSubtitle3": "Consultez votre bateau depuis n'importe où dans le monde, en temps réel. Les données incluent températures, profondeur, vent, humidité, position, tension et bien plus si votre bateau est équipé de capteurs.",
				"projectCardSubtitle4": "Retrouvez toutes vos sorties en un coup d'œil ou sur une carte. Filtrez par date, type de mouillage et plus encore pour découvrir des statistiques incroyables !",
				"checkListHeading": "Des fonctionnalités impressionnantes, toutes automatisées",
				"checkListElementTitle1": "Timelapse",
				"checkListElementTitle2": "Surveillance du bateau",
				"checkListElementTitle3": "Journal de bord automatique",
				"checkListElementTitle4": "Partage d'itinéraire en temps réel",
				"checkListElementTitle5": "Statistiques et cartes",
				"checkListElementTitle6": "Accès IA (agent MCP)",
				"checkListElementTitle7": "Bot Telegram",
				"checkListElementTitle8": "Export",
				"checkListElementTitle9": "Performance polaire",
				"checkListElementTitle10": "Support multi-bateaux",
				"checkListElementTitle11": "Auto-hébergé ou Cloud",
				"checkListElementDescription1": "Timelapse de votre trace. Rejouez vos sorties sur une carte interactive avec toutes les conditions météo.",
				"checkListElementDescription2": "Alertes en temps réel dès que votre bateau passe hors ligne, cesse d'envoyer des données, ou signale une lecture erronée — par Telegram, Pushover ou e-mail.",
				"checkListElementDescription3": "Enregistrez vos sorties automatiquement — aucune application à lancer, aucun bouton à presser.",
				"checkListElementDescription4": "Partagez votre position et votre trace en direct avec vos proches via un lien privé.",
				"checkListElementDescription5": "Suivez vos statistiques. Graphiques et cartes magnifiques.",
				"checkListElementDescription6": "Interrogez Claude, ChatGPT ou Le Chat sur vos journaux de bord et l'état de votre bateau via le serveur MCP de PostgSail.",
				"checkListElementDescription7": "Recevez des notifications et consultez l'état de votre bateau via Telegram.",
				"checkListElementDescription8": "Exportez en CSV, GPX, GeoJSON et KML, et téléchargez vos journaux.",
				"checkListElementDescription9": "Générez des informations de performance basées sur un diagramme polaire.",
				"checkListElementDescription10": "Gérez plusieurs bateaux depuis un seul compte, et passez de l'un à l'autre à tout moment.",
				"checkListElementDescription11": "Faites tourner le même socle open-source vous-même avec Docker ou Kubernetes, ou laissez-nous l'héberger pour vous.",
			},
			"PageExample": {
				"articleTitle": "Article title",
				"articleBody": `Am finished rejoiced drawings so he 
					elegance. Set lose dear upon had two its what seen. 
					Held she sir how know what such whom. 
					Esteem put uneasy set piqued son depend her others. 
					Two dear held mrs feet view her old fine. Bore can 
					led than how has rank. Discovery any extensive has 
					commanded direction. Short at front which blind as. 
					Ye as procuring unwilling principle by.`,
				"articleButtonLabel": "Article button label",
				"article2Title": "Article title",
				"article2Body": `Am finished rejoiced drawings so he 
					elegance. Set lose dear upon had two its what seen. 
					Held she sir how know what such whom. 
					Esteem put uneasy set piqued son depend her others. 
					Two dear held mrs feet view her old fine. Bore can 
					led than how has rank. Discovery any extensive has 
					commanded direction. Short at front which blind as. 
					Ye as procuring unwilling principle by.`,
				"article2ButtonLabel": "Article button label",
				"article3Title": "Article title",
				"article3Body": `Am finished rejoiced drawings so he 
					elegance. Set lose dear upon had two its what seen. 
					Held she sir how know what such whom. 
					Esteem put uneasy set piqued son depend her others. 
					Two dear held mrs feet view her old fine. Bore can 
					led than how has rank. Discovery any extensive has 
					commanded direction. Short at front which blind as. 
					Ye as procuring unwilling principle by.`,
				"article3ButtonLabel": "Article button label",
				"projectCardTitle1": "ROUTE SHARING",
				"projectCardTitle2": "AUTO logging",
				"projectCardTitle3": "boat monitoring",
				"projectCardTitle4": "STATS & Maps",
				"projectCardSubtitle1": "Want to share your real-time location and data with your friends and family? Its easy to toggle on and share a private link with your track and current location mapped & historical track, boat and wind speeds.",
				"projectCardSubtitle2": "Never start (or forget to) start your tracking app again. PostgSail knows when you leave the dock and starts to log your trip automatically. Stats include location names, duration, speed, distance, wind and more. ",
				"projectCardSubtitle3": "Check in on your vessel from anywhere in the world in real-time. Reporting includes temperatures, depth, wind, humidity, location, voltage and many more options if your boat is sensor equipped. ",
				"projectCardSubtitle4": "See all your voyages in a single shot or map. Filter by date, type of moorages and more to see some incredible stats!",
				"checkListHeading": "Features",
				"checkListElementTitle1": "Timelapse",
				"checkListElementTitle2": "Boat Monitoring",
				"checkListElementTitle3": "Automated Logging",
				"checkListElementTitle4": "Realtime Route Sharing",
				"checkListElementTitle5": "Stats and Maps",
				"checkListElementTitle6": "AI/ML",
				"checkListElementDescription1": "Timelapse your track. Replay your trips on a interactive map with all weather condition.",
				"checkListElementDescription2": "Monitor your boat.",
				"checkListElementDescription3": "Log your trips.",
				"checkListElementDescription4": "Go social",
				"checkListElementDescription5": "Track your stats.",
				"checkListElementDescription6": "Predictive failure.",		}
		},
		/* spell-checker: disable */
		"es": {
			"FourOhFour": {
				"not found": "Página no encontrada"
			},
			"Header": {
				"headerTitle": "PostgSail",
				"link1label": "Página de ejemplo",
				"link2label": "GitHub",
				"link3label": "Documentación"
			},
			"Footer": {
				"license": "Licencia Apache",
				"link1label": "Página de ejemplo",
				"link2label": "GitHub",
				"link3label": "Documentación"
			},
			"Home": {
				"heroTitle": "Tu cuaderno de bitácora se escribe solo.",
				"heroSubtitle": "PostgSail convierte los datos Signal K de tu barco en un registro completo: cada travesía, cada escala y cada fondeadero, guardados sobre la marcha. Sin botón de inicio, sin botón de parada, nada que recordar. Ya usado por más de 500 navegantes, con más de 14.000 travesías, 16.000 escalas y 7.500 fondeaderos en todo el mundo.",
				"articleButtonLabel": "Prueba PostgSail gratis ahora",
				"card1Title": "Código abierto",
				"card2Title": "Únete a la comunidad",
				"card3Title": "Personalízalo",
				"card1Paragraph": `Todo el código es de código abierto en GitHub — aloja tu propia instancia, o revisa exactamente cómo se gestionan tus datos.`,
				"card2Paragraph": `Obtén ayuda, comparte tu opinión y habla con otros navegantes y los mantenedores en Discord.`,
				"card3Paragraph": `Crea paneles de Grafana personalizados para la telemetría de tu barco.`,
				"articleTitle": "Timelapse 2D/3D",
				"articleBody": `- Visualiza tu recorrido en tiempo real o histórico como un timelapse animado

- Selecciona una travesía o un rango de fechas con varias travesías

- ¡Compartible! Mantén tus recorridos privados o compártelos con amigos y familiares
				`,
				"article2Title": "Monitorización del barco",
				"article2Body": `- Revisa tu barco desde cualquier parte del mundo, en tiempo real

- Monitoriza viento, profundidad, barómetro, temperaturas y más

- Consulta el histórico de telemetría (hasta 7 días)

- Revisa el estado de la batería y la alimentación

- Recibe alertas automáticas en cuanto tu barco se desconecta, deja de enviar datos, o reporta una lectura rechazada — por Telegram, Pushover o e-mail`,
				"article2ButtonLabel": "Explorar la monitorización",
				"article3Title": "Registro automático",
				"article3Body": `- Totalmente automático. Sin apps que iniciar ni botones que pulsar

- Identifica y nombra automáticamente tus puntos de salida y llegada

- Registra duración, distancia y velocidades media/máxima del barco y del viento

- Añade tus propias notas de travesía en un campo de texto libre

- Cada travesía completada se añade automáticamente a tu cuaderno de bitácora y a tus estadísticas`,
				"article3ButtonLabel": "Ver un cuaderno de bitácora de ejemplo",
				"article4Title": "Hazle una pregunta a tu barco",
				"article4Body": `- PostgSail incluye un servidor MCP (Model Context Protocol) dedicado

- Claude, ChatGPT y Le Chat pueden consultar directamente tus bitácoras, fondeos/amarres y el estado de monitorización en vivo

- Pregunta "¿cómo está mi barco?" o "¿dónde fondeé el verano pasado?" y obtén una respuesta real, basada en tus datos

- Acceso de solo lectura, limitado a tu propio barco`,
				"article4ButtonLabel": "Conecta tu asistente de IA",
				"projectCardTitle1": "COMPARTIR RUTA",
				"projectCardTitle2": "REGISTRO AUTOMÁTICO",
				"projectCardTitle3": "MONITORIZACIÓN DEL BARCO",
				"projectCardTitle4": "ESTADÍSTICAS Y MAPAS",
				"projectCardSubtitle1": "¿Quieres compartir tu posición y datos en tiempo real con amigos y familiares? Activa fácilmente un enlace privado con tu recorrido, posición actual, historial y velocidades del barco y del viento.",
				"projectCardSubtitle2": "No vuelvas a iniciar (u olvidar iniciar) tu app de seguimiento. PostgSail detecta cuándo sales del puerto y empieza a registrar tu travesía automáticamente. Las estadísticas incluyen nombres de lugares, duración, velocidad, distancia, viento y más.",
				"projectCardSubtitle3": "Revisa tu barco desde cualquier parte del mundo, en tiempo real. Los datos incluyen temperaturas, profundidad, viento, humedad, posición, voltaje y muchas más opciones si tu barco tiene sensores.",
				"projectCardSubtitle4": "Consulta todas tus travesías de un vistazo o en un mapa. Filtra por fecha, tipo de fondeo/amarre y más para ver estadísticas increíbles.",
				"checkListHeading": "Funciones increíbles, todas automatizadas",
				"checkListElementTitle1": "Timelapse",
				"checkListElementTitle2": "Monitorización del barco",
				"checkListElementTitle3": "Registro automático",
				"checkListElementTitle4": "Compartir ruta en tiempo real",
				"checkListElementTitle5": "Estadísticas y mapas",
				"checkListElementTitle6": "Acceso de IA (agente MCP)",
				"checkListElementTitle7": "Bot de Telegram",
				"checkListElementTitle8": "Exportación",
				"checkListElementTitle9": "Rendimiento polar",
				"checkListElementTitle10": "Soporte multi-embarcación",
				"checkListElementTitle11": "Autoalojado o en la nube",
				"checkListElementDescription1": "Timelapse de tu recorrido. Revive tus travesías en un mapa interactivo con todas las condiciones meteorológicas.",
				"checkListElementDescription2": "Alertas en tiempo real en cuanto tu barco se desconecta, deja de enviar datos, o reporta una lectura errónea — por Telegram, Pushover o e-mail.",
				"checkListElementDescription3": "Registra tus travesías automáticamente — sin apps que iniciar ni botones que pulsar.",
				"checkListElementDescription4": "Comparte tu posición y recorrido en vivo con amigos y familiares mediante un enlace privado.",
				"checkListElementDescription5": "Sigue tus estadísticas. Gráficos y mapas increíbles.",
				"checkListElementDescription6": "Pregunta a Claude, ChatGPT o Le Chat sobre tus bitácoras y el estado de tu barco a través del servidor MCP de PostgSail.",
				"checkListElementDescription7": "Recibe notificaciones y consulta el estado de tu barco a través de Telegram.",
				"checkListElementDescription8": "Exporta a CSV, GPX, GeoJSON y KML, y descarga tus registros.",
				"checkListElementDescription9": "Genera información de rendimiento basada en un diagrama polar.",
				"checkListElementDescription10": "Gestiona más de un barco desde una sola cuenta, y cambia entre ellos cuando quieras.",
				"checkListElementDescription11": "Ejecuta el mismo núcleo de código abierto tú mismo con Docker o Kubernetes, o deja que nosotros lo alojemos por ti.",
			},
			"PageExample": {
				"articleTitle": "Article title",
				"articleBody": `Am finished rejoiced drawings so he 
					elegance. Set lose dear upon had two its what seen. 
					Held she sir how know what such whom. 
					Esteem put uneasy set piqued son depend her others. 
					Two dear held mrs feet view her old fine. Bore can 
					led than how has rank. Discovery any extensive has 
					commanded direction. Short at front which blind as. 
					Ye as procuring unwilling principle by.`,
				"articleButtonLabel": "Article button label",
				"article2Title": "Article title",
				"article2Body": `Am finished rejoiced drawings so he 
					elegance. Set lose dear upon had two its what seen. 
					Held she sir how know what such whom. 
					Esteem put uneasy set piqued son depend her others. 
					Two dear held mrs feet view her old fine. Bore can 
					led than how has rank. Discovery any extensive has 
					commanded direction. Short at front which blind as. 
					Ye as procuring unwilling principle by.`,
				"article2ButtonLabel": "Article button label",
				"article3Title": "Article title",
				"article3Body": `Am finished rejoiced drawings so he 
					elegance. Set lose dear upon had two its what seen. 
					Held she sir how know what such whom. 
					Esteem put uneasy set piqued son depend her others. 
					Two dear held mrs feet view her old fine. Bore can 
					led than how has rank. Discovery any extensive has 
					commanded direction. Short at front which blind as. 
					Ye as procuring unwilling principle by.`,
				"article3ButtonLabel": "Article button label",
				"projectCardTitle1": "ROUTE SHARING",
				"projectCardTitle2": "AUTO logging",
				"projectCardTitle3": "boat monitoring",
				"projectCardTitle4": "STATS & Maps",
				"projectCardSubtitle1": "Want to share your real-time location and data with your friends and family? Its easy to toggle on and share a private link with your track and current location mapped & historical track, boat and wind speeds.",
				"projectCardSubtitle2": "Never start (or forget to) start your tracking app again. PostgSail knows when you leave the dock and starts to log your trip automatically. Stats include location names, duration, speed, distance, wind and more. ",
				"projectCardSubtitle3": "Check in on your vessel from anywhere in the world in real-time. Reporting includes temperatures, depth, wind, humidity, location, voltage and many more options if your boat is sensor equipped. ",
				"projectCardSubtitle4": "See all your voyages in a single shot or map. Filter by date, type of moorages and more to see some incredible stats!",
				"checkListHeading": "Features",
				"checkListElementTitle1": "Timelapse",
				"checkListElementTitle2": "Boat Monitoring",
				"checkListElementTitle3": "Automated Logging",
				"checkListElementTitle4": "Realtime Route Sharing",
				"checkListElementTitle5": "Stats and Maps",
				"checkListElementTitle6": "Predictive failure",
				"checkListElementDescription1": "Timelapse de tu recorrido. Revive tus travesías en un mapa interactivo con todas las condiciones meteorológicas.",
				"checkListElementDescription2": "Monitoriza tu barco.",
				"checkListElementDescription3": "Registra tus travesías.",
				"checkListElementDescription4": "Compártelo.",
				"checkListElementDescription5": "Sigue tus estadísticas.",
				"checkListElementDescription6": "Detección predictiva de fallos.",
			}

		},
		/* spell-checker: disable */
		"de": {
					"FourOhFour": {
						"not found": "Seite nicht gefunden"
					},
					"Header": {
						"headerTitle": "PostgSail",
						"link1label": "Beispielseite",
						"link2label": "GitHub",
						"link3label": "Dokumentation"
					},
					"Footer": {
						"license": "Apache-Lizenz",
						"link1label": "Beispielseite",
						"link2label": "GitHub",
						"link3label": "Dokumentation"
					},
					"Home": {
						"heroTitle": "Dein Logbuch schreibt sich von selbst.",
						"heroSubtitle": "PostgSail macht aus den Signal-K-Daten deines Bootes einen lückenlosen Verlauf: jeder Törn, jeder Aufenthalt, jeder Liegeplatz – erfasst, während du unterwegs bist. Kein Startknopf, kein Stoppknopf, nichts, woran du denken musst. Über 500 Seglerinnen und Segler vertrauen darauf, mit mehr als 14.000 Törns, 16.000 Aufenthalten und 7.500 Liegeplätzen weltweit.",
						"articleButtonLabel": "PostgSail jetzt kostenlos testen",
						"card1Title": "Open Source",
						"card2Title": "Teil der Community werden",
						"card3Title": "Mach es zu deinem",
						"card1Paragraph": "Der gesamte Code ist Open Source auf GitHub – hoste ihn selbst oder sieh genau nach, wie deine Daten verarbeitet werden.",
						"card2Paragraph": "Hilfe, Feedback und Austausch mit anderen Seglern und den Maintainern auf Discord.",
						"card3Paragraph": "Baue eigene Grafana-Dashboards für die Telemetrie deines Bootes – und zeig genau das, was dir wichtig ist.",
						"articleTitle": "Zeitraffer 2D/3D",
						"articleBody": "- Sieh deinen aktuellen oder vergangenen Track als animierten Zeitraffer\n\n- Wähle einen einzelnen Törn oder einen Zeitraum mit mehreren Fahrten\n\n- Teilbar! Halte Tracks privat oder teile sie mit Freunden und Familie",
						"article2Title": "Bootsüberwachung",
						"article2Body": "- Sieh von überall auf der Welt in Echtzeit nach deinem Boot\n\n- Überwache Wind, Tiefe, Luftdruck, Temperaturen und mehr\n\n- Sieh dir die Telemetrie der letzten 7 Tage an\n\n- Behalte Strom- und Batteriestatus im Blick\n\n- Werde automatisch benachrichtigt, sobald dein Boot offline geht, keine Daten mehr sendet oder einen verworfenen Messwert meldet – per Telegram, Pushover oder E-Mail",
						"article2ButtonLabel": "Überwachung entdecken",
						"article3Title": "Automatisches Logbuch",
						"article3Body": "- Vollautomatisch. Keine App zum Starten, kein Knopf zum Drücken\n\n- Erkennt und benennt Start- und Zielposition von selbst\n\n- Erfasst Dauer, Distanz sowie Durchschnitts- und Höchstwerte von Boots- und Windgeschwindigkeit\n\n- Ergänze eigene Notizen zum Törn in einem freien Textfeld\n\n- Ist der Törn beendet, schickt PostgSail dir das Logbuch automatisch per E-Mail und fügt es deinen Statistiken hinzu",
						"article3ButtonLabel": "Beispiel-Logbuch ansehen",
						"article4Title": "Stell deinem Boot eine Frage",
						"article4Body": "- PostgSail bringt einen eigenen MCP-Server (Model Context Protocol) mit\n\n- Claude, ChatGPT und Le Chat lesen deine Logbücher, Liegeplätze und den aktuellen Status direkt aus\n\n- Frag „Wie geht es meinem Boot?“ oder „Wo habe ich letzten Sommer geankert?“ und bekomme eine echte, datengestützte Antwort\n\n- Nur lesend, und auf dein eigenes Boot beschränkt",
						"article4ButtonLabel": "KI-Assistenten verbinden",
						"projectCardTitle1": "ROUTEN TEILEN",
						"projectCardTitle2": "AUTOMATISCHES Logbuch",
						"projectCardTitle3": "Bootsüberwachung",
						"projectCardTitle4": "STATISTIK & Karten",
						"projectCardSubtitle1": "Du möchtest Position und Daten in Echtzeit mit Freunden und Familie teilen? Ein Klick genügt: Teile einen privaten Link mit deinem Track, der aktuellen Position auf der Karte, dem bisherigen Verlauf sowie Boots- und Windgeschwindigkeit.",
						"projectCardSubtitle2": "Nie wieder eine Tracking-App starten – oder das Starten vergessen. PostgSail merkt, wenn du ablegst, und zeichnet den Törn automatisch auf: Ortsnamen, Dauer, Geschwindigkeit, Distanz, Wind und mehr.",
						"projectCardSubtitle3": "Sieh von überall auf der Welt in Echtzeit nach deinem Boot. Je nach Sensorik meldet PostgSail Temperaturen, Tiefe, Wind, Luftfeuchte, Position, Spannung und vieles mehr.",
						"projectCardSubtitle4": "Alle Törns auf einen Blick oder auf der Karte. Filtere nach Datum, Art des Liegeplatzes und mehr – und entdecke beeindruckende Statistiken!",
						"checkListHeading": "Starke Funktionen, alle automatisch",
						"checkListElementTitle1": "Zeitraffer",
						"checkListElementTitle2": "Bootsüberwachung",
						"checkListElementTitle3": "Automatisches Logbuch",
						"checkListElementTitle4": "Routen in Echtzeit teilen",
						"checkListElementTitle5": "Statistiken und Karten",
						"checkListElementTitle6": "KI-Zugriff (MCP)",
						"checkListElementTitle7": "Telegram-Bot",
						"checkListElementTitle8": "Export",
						"checkListElementTitle9": "Polardiagramm",
						"checkListElementTitle10": "Mehrere Boote",
						"checkListElementTitle11": "Selbst gehostet oder Cloud",
						"checkListElementDescription1": "Zeitraffer deines Tracks. Spiele deine Törns auf einer interaktiven Karte samt Wetterlage ab.",
						"checkListElementDescription2": "Echtzeit-Warnungen, sobald dein Boot offline geht, keine Daten mehr sendet oder einen fehlerhaften Messwert meldet – per Telegram, Pushover oder E-Mail.",
						"checkListElementDescription3": "Zeichne deine Törns automatisch auf – keine App zum Starten, kein Knopf zum Drücken.",
						"checkListElementDescription4": "Teile Position und Track live mit Freunden und Familie über einen privaten Link.",
						"checkListElementDescription5": "Behalte deine Statistiken im Blick. Starke Auswertungen, Diagramme und schöne Karten.",
						"checkListElementDescription6": "Frag Claude, ChatGPT oder Le Chat nach deinen Logbüchern und dem Status deines Bootes – über den MCP-Server von PostgSail.",
						"checkListElementDescription7": "Erhalte Benachrichtigungen und prüfe den Status deines Bootes per Telegram.",
						"checkListElementDescription8": "Export nach CSV, GPX, GeoJSON und KML – lade deine Logbücher herunter.",
						"checkListElementDescription9": "Leistungsdaten auf Basis eines Polardiagramms.",
						"checkListElementDescription10": "Verwalte mehrere Boote in einem Konto und wechsle jederzeit zwischen ihnen.",
						"checkListElementDescription11": "Betreibe denselben Open-Source-Kern selbst mit Docker oder Kubernetes – oder lass uns das Hosting übernehmen.",
					},
					"PageExample": {
						"articleTitle": "Article title",
						"articleBody": `Am finished rejoiced drawings so he 
							elegance. Set lose dear upon had two its what seen. 
							Held she sir how know what such whom. 
							Esteem put uneasy set piqued son depend her others. 
							Two dear held mrs feet view her old fine. Bore can 
							led than how has rank. Discovery any extensive has 
							commanded direction. Short at front which blind as. 
							Ye as procuring unwilling principle by.`,
						"articleButtonLabel": "Article button label",
						"article2Title": "Article title",
						"article2Body": `Am finished rejoiced drawings so he 
							elegance. Set lose dear upon had two its what seen. 
							Held she sir how know what such whom. 
							Esteem put uneasy set piqued son depend her others. 
							Two dear held mrs feet view her old fine. Bore can 
							led than how has rank. Discovery any extensive has 
							commanded direction. Short at front which blind as. 
							Ye as procuring unwilling principle by.`,
						"article2ButtonLabel": "Article button label",
						"article3Title": "Article title",
						"article3Body": `Am finished rejoiced drawings so he 
							elegance. Set lose dear upon had two its what seen. 
							Held she sir how know what such whom. 
							Esteem put uneasy set piqued son depend her others. 
							Two dear held mrs feet view her old fine. Bore can 
							led than how has rank. Discovery any extensive has 
							commanded direction. Short at front which blind as. 
							Ye as procuring unwilling principle by.`,
						"article3ButtonLabel": "Article button label",
						"projectCardTitle1": "ROUTEN TEILEN",
						"projectCardTitle2": "AUTOMATISCHES Logbuch",
						"projectCardTitle3": "Bootsüberwachung",
						"projectCardTitle4": "STATISTIK & Karten",
						"projectCardSubtitle1": "Du möchtest Position und Daten in Echtzeit mit Freunden und Familie teilen? Ein Klick genügt: Teile einen privaten Link mit deinem Track, der aktuellen Position auf der Karte, dem bisherigen Verlauf sowie Boots- und Windgeschwindigkeit.",
						"projectCardSubtitle2": "Nie wieder eine Tracking-App starten – oder das Starten vergessen. PostgSail merkt, wenn du ablegst, und zeichnet den Törn automatisch auf: Ortsnamen, Dauer, Geschwindigkeit, Distanz, Wind und mehr.",
						"projectCardSubtitle3": "Sieh von überall auf der Welt in Echtzeit nach deinem Boot. Je nach Sensorik meldet PostgSail Temperaturen, Tiefe, Wind, Luftfeuchte, Position, Spannung und vieles mehr.",
						"projectCardSubtitle4": "Alle Törns auf einen Blick oder auf der Karte. Filtere nach Datum, Art des Liegeplatzes und mehr – und entdecke beeindruckende Statistiken!",
						"checkListHeading": "Funktionen",
						"checkListElementTitle1": "Zeitraffer",
						"checkListElementTitle2": "Bootsüberwachung",
						"checkListElementTitle3": "Automatisches Logbuch",
						"checkListElementTitle4": "Routen in Echtzeit teilen",
						"checkListElementTitle5": "Statistiken und Karten",
						"checkListElementTitle6": "KI-Zugriff (MCP)",
						"checkListElementDescription1": "Zeitraffer deines Tracks. Spiele deine Törns auf einer interaktiven Karte samt Wetterlage ab.",
						"checkListElementDescription2": "Echtzeit-Warnungen, sobald dein Boot offline geht, keine Daten mehr sendet oder einen fehlerhaften Messwert meldet – per Telegram, Pushover oder E-Mail.",
						"checkListElementDescription3": "Zeichne deine Törns automatisch auf – keine App zum Starten, kein Knopf zum Drücken.",
						"checkListElementDescription4": "Teile Position und Track live mit Freunden und Familie über einen privaten Link.",
						"checkListElementDescription5": "Behalte deine Statistiken im Blick. Starke Auswertungen, Diagramme und schöne Karten.",
						"checkListElementDescription6": "Frag Claude, ChatGPT oder Le Chat nach deinen Logbüchern und dem Status deines Bootes – über den MCP-Server von PostgSail.",
					}
        }
		/* spell-checker: enabled */
    }
);