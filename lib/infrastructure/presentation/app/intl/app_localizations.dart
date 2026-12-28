import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    final localizations = Localizations.of<AppLocalizations>(context, AppLocalizations);
    
    if (localizations == null) {
      return AppLocalizations(const Locale('en', 'US'));
    }
    
    return localizations;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Bottom Navigation
      'nav_home': 'Home',

      'name': 'Name',
      
      // Validation Errors
      'field_required': 'This field is required',
      'name_required': 'Name cannot be blank',
      
      // Home Screen
      'plan_your_next_adventure': 'Plan your next adventure',
      'searching': 'Searching...',
      'search_results': 'Search Results',
      'found': '{0} found',
      'location_selected': 'Location Selected',
      'select_trip': 'Select Trip?',
      'use_trip_template': 'Would you like to use this trip as a template?',
      'cancel': 'Cancel',
      'select': 'Select',
      'try_different_words': 'Try searching with different words',
      'recommended_trips': 'Recommended Trips',
      'search_destinations': 'Search destinations...',
      'no_results_found': 'No results found',
      'selected': 'Selected: {0}',
      'days': '{0} days',
      'brazilian_northeast': 'Brazilian Northeast',
      'southern_brazil': 'Southern Brazil',
      
      // Trip Register Screen
      'new_trip': 'New Trip',
      'trip_data': 'Trip Data',
      'trip_title': 'Trip Title',
      'transport': 'Transport',
      'car': 'Car',
      'motorcycle': 'Motorcycle',
      'bus': 'Bus',
      'airplane': 'Airplane',
      'ship': 'Ship',
      'group_data': 'Group Data',
      'age': 'Age',
      'add_person': 'Add Person',
      'group_members': 'Group Members ({0})',
      'map': 'Map',
      'fullscreen_map': 'Fullscreen Map',
      'register_trip': 'Register Trip',
      'success': 'Success!',
      'trip_created_successfully': 'Trip created successfully!',
      'error': 'Error',
      'ok': 'Ok',
      
      // Trip Validations
      'trip_title_required': 'Trip title is required.',
      'group_empty': 'Please add at least one person to the group.',
      'stops_empty': 'Please add at least one stop to the trip.',
      'age_required': 'Age is required.',
      'age_invalid': 'Age must be a valid number.',
      'start_date_required': 'Start date is required.',
      'end_date_required': 'End date is required.',
      'end_date_error': 'End date cannot be before start date.',

      // Map Screen
      'selectDates': 'Select Dates',
      'startDate': 'Start Date',
      'endDate': 'End Date',
      'selectExperiences': 'Select Experiences',
      'immersionDifferentCulture': 'Immersion in a Different Culture',
      'exploreAlternativeCuisines': 'Explore Alternative Cuisines',
      'visitHistoricalSites': 'Visit Historical Sites',
      'visitLocalEstablishments': 'Visit Local Establishments',
      'contactWithNature': 'Contact With Nature',
      'saveChanges': 'Save Changes',
      'edit': 'Edit',
      'delete': 'Delete',
      'addStop': 'Add Stop',
      'deleteStop': 'Delete Stop',
      'deleteStopConfirm': 'Are you sure you want to delete this stop? This action cannot be undone.',
      'errorAddStopTitle': 'Error in Add Stop',
      'errorAddStopMsg': 'You need to have, at least, one experience.',
      'dates': 'Dates',
      'experiences': 'Experiences',
      'unknownPlace': 'Unknown Place',
      
      // List Trips
      'yourTrips': 'Your Trips',
      'activeTrips': 'Active Trips',
      'concludedTrips': 'Concluded Trips',
      'noActiveTrips': 'No active trips',
      'startPlanning': 'Start planning your next adventure!',
      'noConcludedTrips': 'No concluded trips',
      'completeTrips': 'Complete your trips to see them here',
      'ended': 'Ended',
      'markAsConcluded': 'Mark as Concluded',
      'concludeTrip': 'Conclude Trip',
      'tripEndedOn': 'The trip "{title}" has ended on {date}.',
      'confirmConclude': 'Would you like to mark it as concluded?',
      'notNow': 'Not Now',
      'tripConcludedSuccess': 'Trip marked as concluded!',
      'tripConcludedError': 'Error concluding trip',
      'fieldRequired': 'Field required.',

      // Trip Details Screen
      'deleteTrip': 'Delete Trip',
      'deleteTripConfirm':
          'Are you sure you want to delete "{0}"? This action cannot be undone.',
      'deletingTrip': 'Deleting trip...',
      'tripDeletedSuccess': 'Trip deleted successfully!',
      'tripBooklet': 'Trip Booklet',
      'tripBookletQuestion': 'Would you like to create a booklet for this trip?',
      'create': 'Create',
      'concluded': 'Concluded',
      'tripDetails': 'Trip Details',
      'travelGroup': 'Travel Group',
      'yearsOld': 'years old',
      'tripStops': 'Trip Stops',
      'noStopsAdded': 'No stops added',
      'culture': 'Culture',
      'cuisine': 'Cuisine',
      'history': 'History',
      'local': 'Local',
      'nature': 'Nature',

      'pleaseAddAllPersonPhotos': 'Please add photos for all group members',
      'pleaseAddAllStopData': 'Please add photos and descriptions for all stops',
      'generatingPdf': 'Generating PDF...',
      'tripRoute': 'Trip Route',
      'mapNotAvailable': 'Map not available',
      'citiesVisited': 'Cities Visited ({0})',
      'ourExperience': 'Our Experience',
      'photoGallery': 'Photo Gallery',
      'tripPlanner': 'Trip Planner',
      'quote':
          'A trip is not measured in miles, but in moments. Each page of this booklet holds more than landscapes: spontaneous smiles, unexpected discoveries, conversations that touched the soul, and silences that spoke louder than words.',
      'pdfGeneratedSuccess': 'PDF generated successfully!',
      'pdfGenerationError': 'Error generating PDF: {0}',

      'createBooklet': 'Create Trip Booklet',
      'tripSummary': 'Trip Summary',
      'groupMembersPhotos': 'Group Members Photos',
      'addPhoto': 'Add Photo',
      'writeExperience': 'Write about your experience at',
      'generateBooklet': 'Generate PDF Booklet',
      'errorGeneratingPdf': 'Error generating PDF',
      'addPhotosAllMembers': 'Please add photos for all group members',
      'missingData': 'Missing data',
      'successGeneratingPdf': 'PDF booklet successfully generated!',
      'creatingPdf': 'Creating booklet...',
      'noPhotos': 'No photos added',
      
      'preferences': 'Preferences',
      'theme': 'Theme',
      'theme_system': 'System',
      'theme_light': 'Light',
      'theme_dark': 'Dark',
      'theme_system_hint': "Follows the phone's theme.",
      'theme_light_hint': 'Always light, even when the phone is in dark mode.',
      'theme_dark_hint': 'Always dark, even when the phone is in light mode.',
      'about_app': 'About the app',
      'version': 'Version {0}',
      'maps': 'Maps',
      'settings_not_saved': "Couldn't save your choice. It lasts until you close the app.",
      'language': 'Language',
      'english': 'English',
      'portuguese': 'Portuguese',
      'spanish': 'Spanish',
    },
    'pt': {
      // Bottom Navigation
      'nav_home': 'Início',

      'name': 'Nome',
      
      // Validation Errors
      'field_required': 'Este campo é obrigatório',
      'name_required': 'Nome não pode estar em branco',
      
      // Home Screen
      'plan_your_next_adventure': 'Planeje sua próxima aventura',
      'searching': 'Buscando...',
      'search_results': 'Resultados da Busca',
      'found': '{0} encontrados',
      'location_selected': 'Local Selecionado',
      'select_trip': 'Selecionar Viagem?',
      'use_trip_template': 'Deseja usar esta viagem como modelo?',
      'cancel': 'Cancelar',
      'select': 'Selecionar',
      'try_different_words': 'Tente buscar com outras palavras',
      'recommended_trips': 'Viagens Recomendadas',
      'search_destinations': 'Buscar destinos...',
      'no_results_found': 'Nenhum resultado encontrado',
      'selected': 'Selecionado: {0}',
      'days': '{0} dias',
      'brazilian_northeast': 'Nordeste Brasileiro',
      'southern_brazil': 'Sul do Brasil',
      
      'new_trip': 'Nova Viagem',
      'trip_data': 'Dados da Viagem',
      'trip_title': 'Título da Viagem',
      'transport': 'Transporte',
      'car': 'Carro',
      'motorcycle': 'Moto',
      'bus': 'Ônibus',
      'airplane': 'Avião',
      'ship': 'Navio',
      'group_data': 'Dados do Grupo',
      'age': 'Idade',
      'add_person': 'Adicionar Pessoa',
      'group_members': 'Integrantes do Grupo ({0})',
      'map': 'Mapa',
      'fullscreen_map': 'Mapa em Tela Cheia',
      'register_trip': 'Cadastrar Viagem',
      'success': 'Sucesso!',
      'trip_created_successfully': 'Viagem criada com sucesso!',
      'error': 'Erro',
      'ok': 'Ok',
      
      // Trip Validations
      'trip_title_required': 'O título da viagem é obrigatório.',
      'group_empty': 'Adicione pelo menos uma pessoa ao grupo.',
      'stops_empty': 'Adicione pelo menos uma parada à viagem.',
      'age_required': 'A idade é obrigatória.',
      'age_invalid': 'A idade deve ser um número válido.',
      'start_date_required': 'A data de início é obrigatória.',
      'end_date_required': 'A data de término é obrigatória.',
      'end_date_error': 'A data de término não pode ser anterior à data de início.',

      'selectDates': 'Selecionar Datas',
      'startDate': 'Data de Início',
      'endDate': 'Data de Término',
      'selectExperiences': 'Selecionar Experiências',
      'immersionDifferentCulture': 'Imersão em uma Cultura Diferente',
      'exploreAlternativeCuisines': 'Explorar Culinárias Alternativas',
      'visitHistoricalSites': 'Visitar Locais Históricos',
      'visitLocalEstablishments': 'Visitar Estabelecimentos Locais',
      'contactWithNature': 'Contato com a Natureza',
      'saveChanges': 'Salvar Alterações',
      'edit': 'Editar',
      'delete': 'Excluir',
      'addStop': 'Adicionar Parada',
      'deleteStop': 'Excluir Parada',
      'deleteStopConfirm': 'Tem certeza de que deseja excluir esta parada? Essa ação não pode ser desfeita.',
      'errorAddStopTitle': 'Erro ao Adicionar Parada',
      'errorAddStopMsg': 'Você precisa ter pelo menos uma experiência selecionada.',
      'dates': 'Datas',
      'experiences': 'Experiências',
      'unknownPlace': 'Local Desconhecido',
      
      // List Trips
      'yourTrips': 'Suas Viagens',
      'activeTrips': 'Viagens Ativas',
      'concludedTrips': 'Viagens Concluídas',
      'noActiveTrips': 'Nenhuma viagem ativa',
      'startPlanning': 'Comece a planejar sua próxima aventura!',
      'noConcludedTrips': 'Nenhuma viagem concluída',
      'completeTrips': 'Conclua suas viagens para vê-las aqui',
      'ended': 'Encerrada',
      'markAsConcluded': 'Marcar como Concluída',
      'concludeTrip': 'Concluir Viagem',
      'tripEndedOn': 'A viagem "{title}" terminou em {date}.',
      'confirmConclude': 'Deseja marcá-la como concluída?',
      'notNow': 'Agora não',
      'tripConcludedSuccess': 'Viagem marcada como concluída!',
      'tripConcludedError': 'Erro ao concluir viagem',
      'fieldRequired': 'Campo obrigatório.',

      // Trip Details Screen
      'deleteTrip': 'Excluir Viagem',
      'deleteTripConfirm':
          'Tem certeza de que deseja excluir "{0}"? Essa ação não pode ser desfeita.',
      'deletingTrip': 'Excluindo viagem...',
      'tripDeletedSuccess': 'Viagem excluída com sucesso!',
      'tripBooklet': 'Caderneta de Viagem',
      'tripBookletQuestion': 'Deseja criar uma caderneta para esta viagem?',
      'create': 'Criar',
      'concluded': 'Concluída',
      'tripDetails': 'Detalhes da Viagem',
      'travelGroup': 'Grupo de Viagem',
      'yearsOld': 'anos',
      'tripStops': 'Paradas da Viagem',
      'noStopsAdded': 'Nenhuma parada adicionada',
      'culture': 'Cultura',
      'cuisine': 'Culinária',
      'history': 'História',
      'local': 'Local',
      'nature': 'Natureza',

      'pleaseAddAllPersonPhotos': 'Adicione fotos para todos os membros do grupo',
      'pleaseAddAllStopData': 'Adicione fotos e descrições para todas as paradas',
      'generatingPdf': 'Gerando PDF...',
      'tripRoute': 'Rota da Viagem',
      'mapNotAvailable': 'Mapa não disponível',
      'citiesVisited': 'Cidades Visitadas ({0})',
      'ourExperience': 'Nossa Experiência',
      'photoGallery': 'Galeria de Fotos',
      'tripPlanner': 'Trip Planner',
      'quote':
          'Uma viagem não se mede em milhas, mas em momentos. Cada página deste livreto guarda mais do que paisagens: são sorrisos espontâneos, descobertas inesperadas, conversas que ficaram na alma e silêncios que falaram mais que palavras.',
      'pdfGeneratedSuccess': 'PDF gerado com sucesso!',
      'pdfGenerationError': 'Erro ao gerar PDF: {0}',

      'createBooklet': 'Criar Caderneta da Viagem',
      'tripSummary': 'Resumo da Viagem',
      'groupMembersPhotos': 'Fotos dos Integrantes',
      'addPhoto': 'Adicionar Foto',
      'writeExperience': 'Escreva sobre sua experiência em',
      'generateBooklet': 'Gerar Caderneta em PDF',
      'errorGeneratingPdf': 'Erro ao gerar o PDF',
      'addPhotosAllMembers': 'Adicione fotos para todos os integrantes',
      'missingData': 'Dados faltando',
      'successGeneratingPdf': 'Caderneta gerada com sucesso!',
      'creatingPdf': 'Criando caderneta...',
      'noPhotos': 'Nenhuma foto adicionada',
      
      // Config Screen
      'preferences': 'Preferências',
      'theme': 'Tema',
      'theme_system': 'Sistema',
      'theme_light': 'Claro',
      'theme_dark': 'Escuro',
      'theme_system_hint': 'Acompanha o tema do celular.',
      'theme_light_hint': 'Sempre claro, mesmo com o celular no escuro.',
      'theme_dark_hint': 'Sempre escuro, mesmo com o celular no claro.',
      'about_app': 'Sobre o app',
      'version': 'Versão {0}',
      'maps': 'Mapas',
      'settings_not_saved': 'Não foi possível salvar sua escolha. Ela vale até você fechar o app.',
      'language': 'Idioma',
      'english': 'Inglês',
      'portuguese': 'Português',
      'spanish': 'Espanhol',
    },
    'es': {
      // Bottom Navigation
      'nav_home': 'Inicio',

      'name': 'Nombre',
      
      // Validation Errors
      'field_required': 'Este campo es obligatorio',
      'name_required': 'El nombre no puede estar en blanco',
      
      // Home Screen
      'plan_your_next_adventure': 'Planifica tu próxima aventura',
      'searching': 'Buscando...',
      'search_results': 'Resultados de la Búsqueda',
      'found': '{0} encontrados',
      'location_selected': 'Ubicación Seleccionada',
      'select_trip': '¿Seleccionar Viaje?',
      'use_trip_template': '¿Quieres usar este viaje como plantilla?',
      'cancel': 'Cancelar',
      'select': 'Seleccionar',
      'try_different_words': 'Intenta buscar con otras palabras',
      'recommended_trips': 'Viajes Recomendados',
      'search_destinations': 'Buscar destinos...',
      'no_results_found': 'No se encontraron resultados',
      'selected': 'Seleccionado: {0}',
      'days': '{0} días',
      'brazilian_northeast': 'Nordeste Brasileño',
      'southern_brazil': 'Sur de Brasil',
      
      // Trip Register Screen
      'new_trip': 'Nuevo Viaje',
      'trip_data': 'Datos del Viaje',
      'trip_title': 'Título del Viaje',
      'transport': 'Transporte',
      'car': 'Coche',
      'motorcycle': 'Motocicleta',
      'bus': 'Autobús',
      'airplane': 'Avión',
      'ship': 'Barco',
      'group_data': 'Datos del Grupo',
      'age': 'Edad',
      'add_person': 'Agregar Persona',
      'group_members': 'Miembros del Grupo ({0})',
      'map': 'Mapa',
      'fullscreen_map': 'Mapa en Pantalla Completa',
      'register_trip': 'Registrar Viaje',
      'success': '¡Éxito!',
      'trip_created_successfully': '¡Viaje creado con éxito!',
      'error': 'Error',
      'ok': 'Ok',
      
      // Trip Validations
      'trip_title_required': 'El título del viaje es obligatorio.',
      'group_empty': 'Agrega al menos una persona al grupo.',
      'stops_empty': 'Agrega al menos una parada al viaje.',
      'age_required': 'La edad es obligatoria.',
      'age_invalid': 'La edad debe ser un número válido.',
      'start_date_required': 'La fecha de inicio es obligatoria.',
      'end_date_required': 'La fecha de finalización es obligatoria.',
      'end_date_error': 'La fecha de finalización no puede ser anterior a la fecha de inicio.',

      'selectDates': 'Seleccionar Fechas',
      'startDate': 'Fecha de Inicio',
      'endDate': 'Fecha de Finalización',
      'selectExperiences': 'Seleccionar Experiencias',
      'immersionDifferentCulture': 'Inmersión en una Cultura Diferente',
      'exploreAlternativeCuisines': 'Explorar Cocinas Alternativas',
      'visitHistoricalSites': 'Visitar Sitios Históricos',
      'visitLocalEstablishments': 'Visitar Establecimientos Locales',
      'contactWithNature': 'Contacto con la Naturaleza',
      'saveChanges': 'Guardar Cambios',
      'edit': 'Editar',
      'delete': 'Eliminar',
      'addStop': 'Agregar Parada',
      'deleteStop': 'Eliminar Parada',
      'deleteStopConfirm': '¿Estás seguro de que deseas eliminar esta parada? Esta acción no se puede deshacer.',
      'errorAddStopTitle': 'Error al Agregar Parada',
      'errorAddStopMsg': 'Debes tener al menos una experiencia seleccionada.',
      'dates': 'Fechas',
      'experiences': 'Experiencias',
      'unknownPlace': 'Lugar Desconocido',
      
      // List Trips
      'yourTrips': 'Tus Viajes',
      'activeTrips': 'Viajes Activos',
      'concludedTrips': 'Viajes Concluidos',
      'noActiveTrips': 'No hay viajes activos',
      'startPlanning': '¡Comienza a planear tu próxima aventura!',
      'noConcludedTrips': 'No hay viajes concluidos',
      'completeTrips': 'Completa tus viajes para verlos aquí',
      'ended': 'Finalizado',
      'markAsConcluded': 'Marcar como Concluido',
      'concludeTrip': 'Concluir Viaje',
      'tripEndedOn': 'El viaje "{title}" terminó el {date}.',
      'confirmConclude': '¿Deseas marcarlo como concluido?',
      'notNow': 'Ahora no',
      'tripConcludedSuccess': '¡Viaje marcado como concluido!',
      'tripConcludedError': 'Error al concluir el viaje',
      'fieldRequired': 'Campo obligatorio.',

      // Trip Details Screen
      'deleteTrip': 'Eliminar Viaje',
      'deleteTripConfirm':
          '¿Estás seguro de que deseas eliminar "{0}"? Esta acción no se puede deshacer.',
      'deletingTrip': 'Eliminando viaje...',
      'tripDeletedSuccess': '¡Viaje eliminado exitosamente!',
      'tripBooklet': 'Libreta de Viaje',
      'tripBookletQuestion': '¿Deseas crear una libreta para este viaje?',
      'create': 'Crear',
      'concluded': 'Concluido',
      'tripDetails': 'Detalles del Viaje',
      'travelGroup': 'Grupo de Viaje',
      'yearsOld': 'años',
      'tripStops': 'Paradas del Viaje',
      'noStopsAdded': 'No se agregaron paradas',
      'culture': 'Cultura',
      'cuisine': 'Cocina',
      'history': 'Historia',
      'local': 'Local',
      'nature': 'Naturaleza',

      'pleaseAddAllPersonPhotos': 'Agrega fotos para todos los miembros del grupo',
      'pleaseAddAllStopData': 'Agrega fotos y descripciones para todas las paradas',
      'generatingPdf': 'Generando PDF...',
      'tripRoute': 'Ruta del Viaje',
      'mapNotAvailable': 'Mapa no disponible',
      'citiesVisited': 'Ciudades Visitadas ({0})',
      'ourExperience': 'Nuestra Experiencia',
      'photoGallery': 'Galería de Fotos',
      'tripPlanner': 'Trip Planner',
      'quote':
          'Un viaje no se mide en millas, sino en momentos. Cada página de este cuaderno guarda más que paisajes: sonrisas espontáneas, descubrimientos inesperados, conversaciones que quedaron en el alma y silencios que hablaron más que las palabras.',
      'pdfGeneratedSuccess': '¡PDF generado con éxito!',
      'pdfGenerationError': 'Error al generar el PDF: {0}',

      'createBooklet': 'Crear Libreta del Viaje',
      'tripSummary': 'Resumen del Viaje',
      'groupMembersPhotos': 'Fotos de los Integrantes',
      'addPhoto': 'Agregar Foto',
      'writeExperience': 'Escribe sobre tu experiencia en',
      'generateBooklet': 'Generar Libreta en PDF',
      'errorGeneratingPdf': 'Error al generar el PDF',
      'addPhotosAllMembers': 'Agrega fotos para todos los integrantes',
      'missingData': 'Faltan datos',
      'successGeneratingPdf': '¡Libreta generada con éxito!',
      'creatingPdf': 'Creando libreta...',
      'noPhotos': 'No se agregaron fotos',
      
      'preferences': 'Preferencias',
      'theme': 'Tema',
      'theme_system': 'Sistema',
      'theme_light': 'Claro',
      'theme_dark': 'Oscuro',
      'theme_system_hint': 'Sigue el tema del teléfono.',
      'theme_light_hint': 'Siempre claro, aunque el teléfono esté en modo oscuro.',
      'theme_dark_hint': 'Siempre oscuro, aunque el teléfono esté en modo claro.',
      'about_app': 'Sobre la app',
      'version': 'Versión {0}',
      'maps': 'Mapas',
      'settings_not_saved': 'No se pudo guardar tu elección. Se mantiene hasta que cierres la app.',
      'language': 'Idioma',
      'english': 'Inglés',
      'portuguese': 'Portugués',
      'spanish': 'Español',
    },
  };

  String translate(String key, [List<String>? args]) {
    String translation = _localizedValues[locale.languageCode]?[key] ?? key;
    
    if (args != null) {
      for (int i = 0; i < args.length; i++) {
        translation = translation.replaceAll('{$i}', args[i]);
      }
    }
    
    return translation;
  }

  String get navHome => translate('nav_home');
  String get name => translate('name');
  
  // Getters for Validation Errors
  String get fieldRequired => translate('field_required');
  String get nameRequired => translate('name_required');
  
  // Home Screen
  String get planYourNextAdventure => translate('plan_your_next_adventure');
  String get searchDestinations => translate('search_destinations');
  String get searching => translate('searching');
  String get searchResults => translate('search_results');
  String found(String count) => translate('found', [count]);
  String get locationSelected => translate('location_selected');
  String get selectTrip => translate('select_trip');
  String get useTripTemplate => translate('use_trip_template');
  String get cancel => translate('cancel');
  String get select => translate('select');
  String get noResultsFound => translate('no_results_found');
  String get tryDifferentWords => translate('try_different_words');
  String get recommendedTrips => translate('recommended_trips');
  String selected(String name) => translate('selected', [name]);
  String days(String count) => translate('days', [count]);
  String get brazilianNortheast => translate('brazilian_northeast');
  String get southernBrazil => translate('southern_brazil');
  
  // Getters for Trip Register Screen
  String get newTrip => translate('new_trip');
  String get tripData => translate('trip_data');
  String get tripTitle => translate('trip_title');
  String get transport => translate('transport');
  String get car => translate('car');
  String get motorcycle => translate('motorcycle');
  String get bus => translate('bus');
  String get airplane => translate('airplane');
  String get ship => translate('ship');
  String get groupData => translate('group_data');
  String get age => translate('age');
  String get addPerson => translate('add_person');
  String groupMembers(String count) => translate('group_members', [count]);
  String get map => translate('map');
  String get fullscreenMap => translate('fullscreen_map');
  String get registerTrip => translate('register_trip');
  String get success => translate('success');
  String get tripCreatedSuccessfully => translate('trip_created_successfully');
  String get error => translate('error');
  String get ok => translate('ok');
  
  String get tripTitleRequired => translate('trip_title_required');
  String get groupEmpty => translate('group_empty');
  String get stopsEmpty => translate('stops_empty');
  String get ageRequired => translate('age_required');
  String get ageInvalid => translate('age_invalid');
  String get startDateRequired => translate('start_date_required');
  String get endDateRequired => translate('end_date_required');
  String get endDateError => translate('end_date_error');
  String get unexpectedError => translate('unexpected_error');

  String get selectDates => translate('selectDates');
  String get startDate => translate('startDate');
  String get endDate => translate('endDate');
  String get selectExperiences => translate('selectExperiences');
  String get immersionDifferentCulture => translate('immersionDifferentCulture');
  String get exploreAlternativeCuisines => translate('exploreAlternativeCuisines');
  String get visitHistoricalSites => translate('visitHistoricalSites');
  String get visitLocalEstablishments => translate('visitLocalEstablishments');
  String get contactWithNature => translate('contactWithNature');
  String get saveChanges => translate('saveChanges');
  String get edit => translate('edit');
  String get delete => translate('delete');
  String get addStop => translate('addStop');
  String get deleteStop => translate('deleteStop');
  String get deleteStopConfirm => translate('deleteStopConfirm');
  String get errorAddStopTitle => translate('errorAddStopTitle');
  String get errorAddStopMsg => translate('errorAddStopMsg');
  String get dates => translate('dates');
  String get experiences => translate('experiences');
  String get unknownPlace => translate('unknownPlace');
  
  // Getters for List Trips Screen
  String get yourTrips => translate('yourTrips');
  String get activeTrips => translate('activeTrips');
  String get concludedTrips => translate('concludedTrips');
  String get noActiveTrips => translate('noActiveTrips');
  String get startPlanning => translate('startPlanning');
  String get noConcludedTrips => translate('noConcludedTrips');
  String get completeTrips => translate('completeTrips');
  String get ended => translate('ended');
  String get markAsConcluded => translate('markAsConcluded');
  String get concludeTrip => translate('concludeTrip');
  String tripEndedOn(String title, String date) =>
      translate('tripEndedOn').replaceAll('{title}', title).replaceAll('{date}', date);
  String get confirmConclude => translate('confirmConclude');
  String get notNow => translate('notNow');
  String get tripConcludedSuccess => translate('tripConcludedSuccess');
  String get tripConcludedError => translate('tripConcludedError');
  
  String get deleteTrip => translate('deleteTrip');
  String deleteTripConfirm(String title) =>
      translate('deleteTripConfirm', [title]);
  String get deletingTrip => translate('deletingTrip');
  String get tripDeletedSuccess => translate('tripDeletedSuccess');
  String get tripBooklet => translate('tripBooklet');
  String get tripBookletQuestion => translate('tripBookletQuestion');
  String get create => translate('create');
  String get concluded => translate('concluded');
  String get tripDetails => translate('tripDetails');
  String get travelGroup => translate('travelGroup');
  String get yearsOld => translate('yearsOld');
  String get tripStops => translate('tripStops');
  String get noStopsAdded => translate('noStopsAdded');
  String get culture => translate('culture');
  String get cuisine => translate('cuisine');
  String get history => translate('history');
  String get local => translate('local');
  String get nature => translate('nature');

  String get pleaseAddAllPersonPhotos => translate('pleaseAddAllPersonPhotos');
  String get pleaseAddAllStopData => translate('pleaseAddAllStopData');
  String get generatingPdf => translate('generatingPdf');
  String get tripRoute => translate('tripRoute');
  String get mapNotAvailable => translate('mapNotAvailable');
  String citiesVisited(int count) =>
      translate('citiesVisited', [count.toString()]);
  String get ourExperience => translate('ourExperience');
  String get photoGallery => translate('photoGallery');
  String get tripPlanner => translate('tripPlanner');
  String get quote => translate('quote');
  String get pdfGeneratedSuccess => translate('pdfGeneratedSuccess');
  String pdfGenerationError(String error) =>
      translate('pdfGenerationError', [error]);

  String get createBooklet => translate('createBooklet');
  String get tripSummary => translate('tripSummary');
  String get groupMembersPhotos => translate('groupMembersPhotos');
  String get addPhoto => translate('addPhoto');
  String get writeExperience => translate('writeExperience');
  String get generateBooklet => translate('generateBooklet');
  String get errorGeneratingPdf => translate('errorGeneratingPdf');
  String get addPhotosAllMembers => translate('addPhotosAllMembers');
  String get missingData => translate('missingData');
  String get successGeneratingPdf => translate('successGeneratingPdf');
  String get creatingPdf => translate('creatingPdf');
  String get noPhotos => translate('noPhotos');

  String get preferences => translate('preferences');
  String get theme => translate('theme');
  String get themeSystem => translate('theme_system');
  String get themeLight => translate('theme_light');
  String get themeDark => translate('theme_dark');
  String get themeSystemHint => translate('theme_system_hint');
  String get themeLightHint => translate('theme_light_hint');
  String get themeDarkHint => translate('theme_dark_hint');
  String get aboutApp => translate('about_app');
  String version(String number) => translate('version', [number]);
  String get maps => translate('maps');
  String get settingsNotSaved => translate('settings_not_saved');
  String get language => translate('language');
  String get english => translate('english');
  String get portuguese => translate('portuguese');
  String get spanish => translate('spanish');
  String get deleteText => translate('delete');
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'pt', 'es'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}