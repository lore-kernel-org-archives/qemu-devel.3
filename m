Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8577606A329
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cnEz7sZC;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cnEz7sZC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc172-0005NQ-Hk; Fri, 11 Dec 2026 08:56:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Varshit.Pandya@arm.com>)
 id 1xbyIu-0004jM-PV; Fri, 11 Dec 2026 05:56:44 -0500
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Varshit.Pandya@arm.com>)
 id 1xbyIs-0003Ro-J8; Fri, 11 Dec 2026 05:56:44 -0500
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=peFz9LN5IVdKn+mr6GtC2WryqD4qALUiilHImCO9L7rNPGy/91aYXGtE6wGNer86mcg6cTXgME1P3wWuWKKWpuHFvqImfU+WMnIuN0VtVqV6hFMb187crFmnahnKSJDAX2CiK339MxVCIJW5kc9goyhNm38iuZYb3Htfxh/JMDel08PZtXqdhcg07TWaMwLLJ/MwgQMolg7dPeVCikGVUyBAzAwzoW4Qsy0OXWIVhfhaQV5YwcTpbBHgSz0sMpxwQYke8ftZiZCgS8NgyYiiAko8IR65oHeayxXpz6Yo5DCsHiudfbBoUjbdp18afVPfzfl9Gvd6sTIvbFZZrjO9Og==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ovTYhwR+dLC4sVanNYyMXzRqvHWUqFHfNkckGVsWxkk=;
 b=MQrYoXLe70IKtMHoFJIDK921yJtaRU3X3C9c3XTmdFVT/f4BZjgb1VRZa2B6stxxJ0AVjK+lTvXgpR6R/JYHhs79Q22bKTgT92zMgXG7SfiF9WLNwddVP2zWHwu6/8jzhe9hrdsTRit6Rd2vBMRrBzB+gawBfAANEg09ei6dxrwRrvzWeq5v62mFXnA7v/SqfLf0PAWX3DSzsgHa0uYiq12Cx/SoN4UbZARBw3JS81NXxWs0kCEvnEKO1zhMaGYcfq55aW2zzofx96ekBbBGhUufRM/f5gcnKr1AMajzOAgAiQWK+GQcIoVAi1kfZJHCQitJZbmo2ALUjS/au6Mtxw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=edk2.groups.io smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ovTYhwR+dLC4sVanNYyMXzRqvHWUqFHfNkckGVsWxkk=;
 b=cnEz7sZCcN7iSPSM3ZRo4aU3s5kg8i/xNRAOcQaqTCypUmj6w+KamaCEa9KoqlW+5Hyjt497aI7hE/sBogorz2YxbABJfCZTkEMscWdOQNF3v56InX1S0BDGxaNtEc03pTG2+CzV33EEPuKxLLIs800yEeZdO4IM0SgKeqYuNmw=
Received: from ZR0P278CA0197.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:44::8) by
 BESPR08MB576727.eurprd08.prod.outlook.com (2603:10a6:b10:10f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 10:56:33 +0000
Received: from ZR1PEPF0000E460.eurprd04.prod.outlook.com
 (2603:10a6:910:44:cafe::63) by ZR0P278CA0197.outlook.office365.com
 (2603:10a6:910:44::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 10:56:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E460.mail.protection.outlook.com (10.167.241.58) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 10:56:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k75AX7S9kiV5T1ngczwoyrniCkQVd+80H8KXOwwJaXa/wo6AbADKAzy9OzLG3g/7HEPPNsThcim2tLn4s970NtJkIpLELBAxnGpC7xyIpBBfwtSSK1SivbVXliMZdx3KPl58ZWVTzMnryQELWV+DJF20h1S8vJy55VQAQWxEpSJj7wFy08HLCq0tEKpwCpYKftN4pET4j+Fs1QD8PtB5aQoFvZknNtS4xMJHGgDrp8wqFNljxnz1vhQlpiHIupWQSvwVR8Sh7mCD9fu3mDevH8UhEFL3UwXr3FR8FIEK+uaH51h+bIYF6BgAbb8+Iq+koCUr4awOkL2IqPf0mZCABQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ovTYhwR+dLC4sVanNYyMXzRqvHWUqFHfNkckGVsWxkk=;
 b=s4dyUYqCfQbr11yGE0FWZQ/svGQXm5uwOEQ7cV5ZPRV/O86APnJDL0TwGOfvxSGmcW3WK6aQ7BOxnZ7Khz2Pxw3Gkosx0FTpB2oip/q2z0+Dh2h8hZotioLhuZ+JsI3REHzciNQXYQvAYemX/j4VXEGLsDzlecXB9g4YrlV4jZ/lNPbDIJtgwkkZC9EwIDW0ybMbJpiUisyPL8izvgsRvVfufZIjW3bVpqHMov9lNT4ILg9AG3/eQC5ITjGABp4vmFCvH4xJCulSHVDCFMEd8s1RDsoF3Jg1zsQ+vxgG/aNQVeVv1pMKBBrTS9XGJmCwoJWG/lkOZhM/Ku5SBksg+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ovTYhwR+dLC4sVanNYyMXzRqvHWUqFHfNkckGVsWxkk=;
 b=cnEz7sZCcN7iSPSM3ZRo4aU3s5kg8i/xNRAOcQaqTCypUmj6w+KamaCEa9KoqlW+5Hyjt497aI7hE/sBogorz2YxbABJfCZTkEMscWdOQNF3v56InX1S0BDGxaNtEc03pTG2+CzV33EEPuKxLLIs800yEeZdO4IM0SgKeqYuNmw=
Received: from AS4PR08MB7806.eurprd08.prod.outlook.com (2603:10a6:20b:519::7)
 by AM8PR08MB6515.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 10:55:57 +0000
Received: from AS4PR08MB7806.eurprd08.prod.outlook.com
 ([fe80::18f0:81:ab40:9f70]) by AS4PR08MB7806.eurprd08.prod.outlook.com
 ([fe80::18f0:81:ab40:9f70%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 10:55:57 +0000
From: Varshit Pandya <Varshit.Pandya@arm.com>
To: "devel@edk2.groups.io" <devel@edk2.groups.io>, "tdave@nvidia.com"
 <tdave@nvidia.com>, "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>, "peter.maydell@linaro.org"
 <peter.maydell@linaro.org>, "mst@redhat.com" <mst@redhat.com>,
 "marcel@redhat.com" <marcel@redhat.com>, "devel@edk2.groups.io"
 <devel@edk2.groups.io>, "alwilliamson@nvidia.com" <alwilliamson@nvidia.com>,
 "jgg@nvidia.com" <jgg@nvidia.com>, "skolothumtho@nvidia.com"
 <skolothumtho@nvidia.com>, "ardb@kernel.org" <ardb@kernel.org>,
 "kraxel@redhat.com" <kraxel@redhat.com>, "clg@redhat.com" <clg@redhat.com>
Subject: Re: [edk2-devel] [PATCH v3 0/5] hw/pci, hw/arm/virt: fixed PCI BAR
 placement
Thread-Topic: [edk2-devel] [PATCH v3 0/5] hw/pci, hw/arm/virt: fixed PCI BAR
 placement
Thread-Index: AQHde+B8mceTlsGlTU6dbs1q1BAN0bdTTEkAgAR3rXo=
Date: Fri, 11 Dec 2026 10:55:57 +0000
Message-ID: <AS4PR08MB780660251F37FC1D7C4B697485532@AS4PR08MB7806.eurprd08.prod.outlook.com>
References: <20261123221105.37029-1-tdave@nvidia.com>
 <001f2abe-0f47-4631-bd6e-ba9c5e652cdc@nvidia.com>
In-Reply-To: <001f2abe-0f47-4631-bd6e-ba9c5e652cdc@nvidia.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-reactions: allow
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS4PR08MB7806:EE_|AM8PR08MB6515:EE_|ZR1PEPF0000E460:EE_|BESPR08MB576727:EE_
client-request-id: e7883150-fa2c-4aa4-9138-479e89a75e21
request-id: 0da6bd62-4ac2-471d-b91c-08df57755600
X-MS-Office365-Filtering-Correlation-Id: 2d35a4eb-1f7c-4113-7d32-08df57756af3
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|4022899009|23010399003|366016|1800799024|7416014|376014|4143699003|11063799006|6133799003|261009223027099003|13003099007|8096899003|18002099003|22082099003|261022105027099003|56012099006|261028144727099003|10067099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261021123027099003|38070700021|261102123227099003;
X-Microsoft-Antispam-Message-Info-Original: LF0pSf/dnq8MEF27whr8zpGLSMCO830VhLrp+H/3YF0zKaLcOzMo1RB2qLR1u3Z3fo5uf1GESl5Ir7z0fpvwRUSnSxXl4cTDd47LyqZsIaILf1VvPFLkmEd+H1nAByCFWFH5K6XdFlZxr9P2/NenuFe8qrtuhfOK3qj1hDMgOFxL7d0Buxk2F+a5o7OJMMoGpk3Y9yokE9fi0Vnt1gPEM0iaxM0zh9yQqxHSG25fq3T0IgRI4khFjXHZ8nK6BrATrrGc0r9FYEbqcO79q1Cu553jI7hDL/bn0hMw2a5BZhGQOf6PDRAb+jYgRF7VY7sgoLbPeptdmyHdl3+AkJl8870vtM5zZs6/Bpu1v32tjS9cZxqS0CZ5koqRpzdjEFSTrrscIlQZTYJL6GVntec+6JpA4CbxY3/QAvDn81DTKmupFwnLeETPLkii0ZmkV/43stRHBabdCccQAjKAUJTU5lVbFlQKkHPFlW0WXlED/YHM6uNGimnYCfLD4NUSAcexXWH4sAFpv7sELApYYRddjvcfuiuHx6IRvmcDGaS5J/IVCFpe3QJRWSmHwSfzfU/Tsv0OURZEq6xu5s49FGsBukvctMqA7XNiVtq+TcMsxYy5rNlatMgRZUiQvBGcFsrL8VhDrE9yUm+c9Z//v6AuIXH3SZiS06vcBQytDtcn8UiB6PYJpTdATuDz4w1hXdWf
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(4022899009)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(6133799003)(261009223027099003)(13003099007)(8096899003)(18002099003)(22082099003)(261022105027099003)(56012099006)(261028144727099003)(10067099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261021123027099003)(38070700021)(261102123227099003);
 DIR:OUT; SFP:1101; 
Content-Type: multipart/alternative;
 boundary="_000_AS4PR08MB780660251F37FC1D7C4B697485532AS4PR08MB7806eurp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: D1WwjLXOeUOymoa8jB2V/Rg4faLRF8xw6fYr1UiYLOt79s0IInZ4Pf0Zs4xDn5iVhqjUGbgkWnnZLXXwfSaZyUtmEGcO8L5ejp6adMaWRQ30cKBQOqGpEh/c+KAKDa7YQRxKzljd/0haMaZdaoaXDb9v1Oo3j6OrbY1a+dWrYj4dUe9EL0loVs5BJ+6vLv5iUmU0CimSQhwJ25YYaxyz82IheS6KbQ1VBhPsaNdQrhblbXaQiZn/sQUzVOAF9ufklsrni8qiifqRUxrjbUy/Qx2uWslFUR7c4ZPNyJw9Iq0uyTDKzebWbjf3o5EuqAk39He/MinOxGQ5iL58shZk1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB6515
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: ZR1PEPF0000E460.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 0da6bd62-4ac2-471d-b91c-08df57755600
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|23010399003|14060799003|35042699022|7416014|4022899009|82310400026|18002099003|22082099003|261026121527099003|56012099006|261021123027099003|10067099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261026140227099003|11063799006|4143699003|6133799003|13003099007|261009223027099003|8096899003;
X-Microsoft-Antispam-Message-Info: WzGj2Mz+BNbXeVOdfyPGPuzzAk/m18Qb/AfrSHSx5qQWqIcAltpJKqMbnSzflintfd9n3FlsKfV5V0tKEiv0uMAWwoOUovyjQ6IFjWi+GQHMXLaTw5tQQTomWBGUwSdLZmEPpWz4WQMGkqUtgFsbTdJwle9zqSb/XVIwCPRcniQsp53gkQnz63Y/nDgGoQR41wlaI0q761bjiWMZ3lM8kWoJwIcvTQo9k+/JY2bUZ2KVwD9EXbzihVfxnywV7bXGDbbLlEPwA6boIrYhR8ugvv84N25HZSFQUYYZg8tTW9tOuag+/RoCCz6MmpjqsFgOO0ztyb3Bni+m9gACygt64lNvJQAn/ZJgTt63nshXzTPxJ0YXRb+d+p9zrTskqOBhA0d72PpggLjZTSPzK1RkEdq0xWAPxAA89LQ5WXm9djdK2DK9skIo/igPWfqyxrcT6kMTE1O1pj2hY6hT7hEZ83tFR5usms+Y0PMXec9OBJcBc6JIyhkMoOOVfblT3WFSDMY4qPIFT+znvMpp1iqusfSqC+AKF5TioovWHS0xAs6qmXW+9rRfjIdxJOJM7+0mr9ZKRpfYT9oyBElaoVkICFE05MEc1KNc1qB9FDj22kmmjdi6EI4CvH7IKkdTEKgBsNE9SNnoa7av0+mXA9LxDX3t6GCVdg2eDSsLS6tV+Wo=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(14060799003)(35042699022)(7416014)(4022899009)(82310400026)(18002099003)(22082099003)(261026121527099003)(56012099006)(261021123027099003)(10067099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026140227099003)(11063799006)(4143699003)(6133799003)(13003099007)(261009223027099003)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +KyiLJSLsKjIWuhrY1ra8jf5+OWZj7yuKCSh+zXz8NLmuBJ8wqv82T7a3p9g2cFN0ilUz4zAliJpsmfKJ2nOMNwKYSiRTmFsxAZYM8HnL2MRtWAFCstF8gONYA93HHyLXJ9PwJJNRKlk7j9ujwQo/P5kJXa/zNQBPUzGwdgWCyrXfhCCrZQHLM1KAoUObVuOzjCttYRUCgPbSJislRCvMghVpeEKwNp/dKCPtbPFHP2lXgz3Nm3AJgpNoXY2ss+HnIcvTvgSQoZLRxhJfFxNmdKVLmkqGW5UguHkkQPoLXf+UowMW0h0vLRdvT8UnmK3S0+yzL6pep6r7JUXeLvFPvHCZp6OjjGc1KXZG03d2bmJhTX7QUI4xnHKDGi3sZS1z453PY0VhQu+EUNEhfASBf8IqJxENlpUOGVZb8YL0R2/F36Rbye8x09aj9zygw9A
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:56:32.5324 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d35a4eb-1f7c-4113-7d32-08df57756af3
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E460.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR08MB576727
Received-SPF: pass client-ip=2a01:111:f403:c202::7;
 envelope-from=Varshit.Pandya@arm.com;
 helo=GVXPR05CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:56:22 -0500
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_AS4PR08MB780660251F37FC1D7C4B697485532AS4PR08MB7806eurp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hello Tushar,

Please raise a GitHub PR for the changes since we use that workflow now.
The corresponding reviewers and maintainers for your changes would be autom=
atically added.
This link should help https://www.tianocore.org/tianocore-wiki.github.io/de=
velopment/contribution-guides/github_pr_tips.html

Thanks,
Varshit.

From: Tushar Dave via devel <tdave=3Dnvidia.com@groups.io>
Date: Tuesday, 8 December 2026 at 21:13
To: qemu-devel@nongnu.org <qemu-devel@nongnu.org>
Cc: qemu-arm@nongnu.org <qemu-arm@nongnu.org>; peter.maydell@linaro.org <pe=
ter.maydell@linaro.org>; mst@redhat.com <mst@redhat.com>; marcel@redhat.com=
 <marcel@redhat.com>; devel@edk2.groups.io <devel@edk2.groups.io>; alwillia=
mson@nvidia.com <alwilliamson@nvidia.com>; jgg@nvidia.com <jgg@nvidia.com>;=
 skolothumtho@nvidia.com <skolothumtho@nvidia.com>; ardb@kernel.org <ardb@k=
ernel.org>; kraxel@redhat.com <kraxel@redhat.com>; clg@redhat.com <clg@redh=
at.com>
Subject: Re: [edk2-devel] [PATCH v3 0/5] hw/pci, hw/arm/virt: fixed PCI BAR=
 placement



On 11/23/2026 4:11 PM, Tushar Dave wrote:
> This patch series introduces a mechanism to specify Guest Physical Addres=
ses
> (GPAs) for PCI BARs, allowing explicit placement of guest MMIO BAR addres=
ses
> to match host physical addresses for assigned devices.

Gentle ping on v3. I would appreciate your review. Thank you.

-Tushar


-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
Groups.io Links: You receive all messages sent to this group.
View/Reply Online (#122302): https://edk2.groups.io/g/devel/message/122302
Mute This Topic: https://groups.io/mt/122425453/8778942
Group Owner: devel+owner@edk2.groups.io
Unsubscribe: https://edk2.groups.io/g/devel/unsub [varshit.pandya@arm.com]
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-


IMPORTANT NOTICE: The contents of this email and any attachments are confid=
ential and may also be privileged. If you are not the intended recipient, p=
lease notify the sender immediately and do not disclose the contents to any=
 other person, use it for any purpose, or store or copy the information in =
any medium. Thank you.

--_000_AS4PR08MB780660251F37FC1D7C4B697485532AS4PR08MB7806eurp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body>
<div style=3D"direction: ltr; font-family: Aptos, Arial, Helvetica, sans-se=
rif; font-size: 12pt; color: rgb(0, 0, 0);">
Hello Tushar,</div>
<div style=3D"direction: ltr; font-family: Aptos, Arial, Helvetica, sans-se=
rif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"direction: ltr; font-family: Aptos, Arial, Helvetica, sans-se=
rif; font-size: 12pt; color: rgb(0, 0, 0);">
Please raise a GitHub PR for the changes since we use that workflow now.</d=
iv>
<div style=3D"direction: ltr; font-family: Aptos, Arial, Helvetica, sans-se=
rif; font-size: 12pt; color: rgb(0, 0, 0);">
The corresponding reviewers and maintainers for your changes would be autom=
atically added.</div>
<div style=3D"direction: ltr; font-family: Aptos, Arial, Helvetica, sans-se=
rif; font-size: 12pt;">
<span style=3D"color: rgb(0, 0, 0);">This link should help <a href=3D"https=
://www.tianocore.org/tianocore-wiki.github.io/development/contribution-guid=
es/github_pr_tips.html" data-outlook-id=3D"84cde387-0a66-4ab0-9ec6-d7bf2372=
2a6b">
https://www.tianocore.org/tianocore-wiki.github.io/development/contribution=
-guides/github_pr_tips.html</a></span></div>
<div style=3D"direction: ltr; font-family: Aptos, Arial, Helvetica, sans-se=
rif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"direction: ltr; font-family: Aptos, Arial, Helvetica, sans-se=
rif; font-size: 12pt; color: rgb(0, 0, 0);">
Thanks,</div>
<div style=3D"direction: ltr; font-family: Aptos, Arial, Helvetica, sans-se=
rif; font-size: 12pt; color: rgb(0, 0, 0);">
Varshit.</div>
<div style=3D"direction: ltr; font-family: Aptos, Arial, Helvetica, sans-se=
rif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div id=3D"mail-editor-reference-message-container">
<div style=3D"padding: 3pt 0in 0in; border-width: 1pt medium medium; border=
-style: solid none none; border-color: rgb(181, 196, 223) currentcolor curr=
entcolor;">
<div style=3D"text-align: left; font-family: Aptos; font-size: 12pt; color:=
 black;">
<b>From: </b>Tushar Dave via devel &lt;tdave=3Dnvidia.com@groups.io&gt;<br>
<b>Date: </b>Tuesday, 8 December 2026 at 21:13<br>
<b>To: </b>qemu-devel@nongnu.org &lt;qemu-devel@nongnu.org&gt;<br>
<b>Cc: </b>qemu-arm@nongnu.org &lt;qemu-arm@nongnu.org&gt;; peter.maydell@l=
inaro.org &lt;peter.maydell@linaro.org&gt;; mst@redhat.com &lt;mst@redhat.c=
om&gt;; marcel@redhat.com &lt;marcel@redhat.com&gt;; devel@edk2.groups.io &=
lt;devel@edk2.groups.io&gt;; alwilliamson@nvidia.com &lt;alwilliamson@nvidi=
a.com&gt;;
 jgg@nvidia.com &lt;jgg@nvidia.com&gt;; skolothumtho@nvidia.com &lt;skoloth=
umtho@nvidia.com&gt;; ardb@kernel.org &lt;ardb@kernel.org&gt;; kraxel@redha=
t.com &lt;kraxel@redhat.com&gt;; clg@redhat.com &lt;clg@redhat.com&gt;<br>
<b>Subject: </b>Re: [edk2-devel] [PATCH v3 0/5] hw/pci, hw/arm/virt: fixed =
PCI BAR placement<br>
<br>
</div>
</div>
<div id=3D"mail-editor-reference-message-body">
<div class=3D"ms-outlook-mobile-reference-message skipProofing">
<meta name=3D"Generator" content=3D"Microsoft Exchange Server">
</div>
<div class=3D"PlainText" style=3D"font-size: 11pt;"><br>
<br>
On 11/23/2026 4:11 PM, Tushar Dave wrote:<br>
&gt; This patch series introduces a mechanism to specify Guest Physical Add=
resses<br>
&gt; (GPAs) for PCI BARs, allowing explicit placement of guest MMIO BAR add=
resses<br>
&gt; to match host physical addresses for assigned devices.<br>
<br>
Gentle ping on v3. I would appreciate your review. Thank you.<br>
<br>
-Tushar<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Groups.io Links: You receive all messages sent to this group.<br>
View/Reply Online (#122302): <a href=3D"https://edk2.groups.io/g/devel/mess=
age/122302" data-outlook-id=3D"c3498b6f-2d69-4bce-8a8d-a428c38c5646">
https://edk2.groups.io/g/devel/message/122302</a><br>
Mute This Topic: <a href=3D"https://groups.io/mt/122425453/8778942" data-ou=
tlook-id=3D"db25edf1-a38e-448c-b80b-fcde8b9d5720">
https://groups.io/mt/122425453/8778942</a><br>
Group Owner: devel+owner@edk2.groups.io<br>
Unsubscribe: <a href=3D"https://edk2.groups.io/g/devel/unsub" data-outlook-=
id=3D"b3c83f9e-6f43-4321-aa65-366893780868">
https://edk2.groups.io/g/devel/unsub</a> [varshit.pandya@arm.com]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
<br>
</div>
</div>
</div>
IMPORTANT NOTICE: The contents of this email and any attachments are confid=
ential and may also be privileged. If you are not the intended recipient, p=
lease notify the sender immediately and do not disclose the contents to any=
 other person, use it for any purpose,
 or store or copy the information in any medium. Thank you.
</body>
</html>

--_000_AS4PR08MB780660251F37FC1D7C4B697485532AS4PR08MB7806eurp_--

