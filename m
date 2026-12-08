Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35B6606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=AkaOhzLj;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=RbpqZ8d8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xatrl-0005VB-RF; Tue, 08 Dec 2026 07:00:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xatre-0005Sh-Ke
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 07:00:13 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xatrc-0001q5-8A
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 07:00:10 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8BPvaq1519531; Tue, 8 Dec 2026 03:59:29 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=JaFDY3SgGgEyHblrk7tsn48u90C0h2nm2FHPxlV5E
 90=; b=AkaOhzLjKGYN3PpyMpbHzV3YZHCXSVArw07j20hvbjWLg/ZfZ8+tNPjQJ
 G2X4wn1UAEpVR0WqHZITAk1nvFoQn+TPMnxR999EtqMca/f0+5L/AvER9cdNiTSX
 KDrfuEyVeicPVexVV88DpV7COwisLvfTV8bwzEF+IhIUGMjFHyOlo9zOhLIK4RRK
 vec5MTj8kZ8ksV3J7EZVD7gk7ekJiG1AbK0XvxyGm+HKNTD+cQOgldk8TelrrOqv
 jEpJKOXkRIsFgwP4luRBe/T++/Wa3ZL/2zm5vV+Qe8j65AY70OoMDbW9WMpqHcfP
 8LYsm4Fk0DW4ODJRNFrGZChVzriIQ==
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazon11020126.outbound.protection.outlook.com
 [52.101.193.126])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4je3s39vph-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 03:59:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3F3lmlhbq1L9kcPBkZator0mq8ROJtRAVcxzYQfXuCGIPL5hMmZnvu5kCIXcanXP1jmb/1scHf0GnobJ2+yq+hZ3PMHeUuV3UbDez+bVZU2+f8Iuny2KHKzOefIxir6+QVqaNTJTw0fYRLUIcSzlqY5xeiWg5Nrn4lv4uUKeUmRjxiy1DMdqKhboDS/8nKJxthoijnghwYY0tyu6P0Zat6DfO/XqZttCI2879VH/yP0tYdlTY1Syzvh9aiAvOvfLS5vaN1MwaRDrQb/hY2VzPD7PK5g80Y732XAruW4/x2wQ5AVIHRK7ExC2tjtW0vGufewCtYT5AZNJHYyu07Pcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JaFDY3SgGgEyHblrk7tsn48u90C0h2nm2FHPxlV5E90=;
 b=M24DzEXk4SrfFlPsSyLwqxXEhPY0tS733sSB8UiSWutQzWqre7FApo3cVCp7kXOeNrz4gIszfnOFYigEaR0wcYtVjRl3zZUEqZPJNGXH1nQeZgGltX18fwqTJqwNDitPcE4tLy/HEL864hIAOAiQk5mJsOILVQBM/6nBaHGjcgiHcCzFz8WEtRl18D//fwdTo5+/KBI+fpevvyXQbKbHcRglRXZVakT72VAK5+7NJAPwrbaLNputQ2xmRXCygDRfuJ6bix6D4uIiU0DFT77YG7rQngvPkRpTtz7Er3aMZi6dR8fHkNOL4f7tSSJ8ANP8hf3/0dRZSQLOpAtotVafwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JaFDY3SgGgEyHblrk7tsn48u90C0h2nm2FHPxlV5E90=;
 b=RbpqZ8d8NLwxSvwcCnVIgwBaMLUaWLb01wgIbXNUr09M+rlldgVrw3MVdMfHC6nbr+fymtsNpELSrEu3yWLcYTQM+hMDSGvcqMZy9y76Gz1Zhbtundt4hTmJgJTsVDB0URK8figmgrHv0i6JjayGC3VJpaT8XWyPJBN5V2cSffmu7CjK6/bW59/5BK90SloupbeHj58MQdvWmPYuqYpK5u3IQQx0gKoXXXLVg7cpc8DATjdDvAliyHPnIJp/FTfbRioR8+mh/21Zh0SLOiZDNsE2Uibg3/ApvA9QFgaadl6/ru272w67jR1HPDvmO2gC6F7cBgMvEM3Sa5iF1MDbFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by DSWPR02MB11395.namprd02.prod.outlook.com (2603:10b6:8:356::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:59:27 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:27 +0000
Message-ID: <2fe6ed63-c9c2-4f4b-a3fe-d3b5280de4bd@nutanix.com>
Date: Tue, 8 Dec 2026 11:59:15 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: KVM/QEMU community call agenda items for today?
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Albert Esteve <aesteve@redhat.com>, Alberto Faria <afaria@redhat.com>,
 Alessandro Di Federico <ale@rev.ng>,
 Alistair Francis <alistair.francis@wdc.com>,
 Anton Johansson <anjo@rev.ng>, Markus Armbruster <armbru@redhat.com>,
 Brian Cain <bcain@quicinc.com>, "Daniel P. Berrange" <berrange@redhat.com>,
 Chao Peng <chao.p.peng@linux.intel.com>, cjia@nvidia.com,
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>,
 Chris Wedgwood <cw@f00f.org>, dbarboza@qti.qualcomm.com,
 Demi Marie Obenour <demiobenour@gmail.com>, dhedde@kalrayinc.com,
 Eric Blake <eblake@redhat.com>, eblot@rivosinc.com,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Eduardo Habkost <eduardo@habkost.net>,
 Elena Ufimtseva <elena.ufimtseva@oracle.com>,
 Auger Eric <eric.auger@redhat.com>, felipe@nutanix.com,
 helge.deller@googlemail.com, Alyssa Ross <hi@alyssa.is>,
 iggy@theiggy.com, Warner Losh <imp@bsdimp.com>,
 jacob.oursland@gmail.com, Jan Kiszka <jan.kiszka@web.de>,
 Jason Gunthorpe <jgg@nvidia.com>, jidong.xiao@gmail.com,
 Jim Shu <jim.shu@sifive.com>, Joao Martins <joao.m.martins@oracle.com>,
 Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
 Luc Michel <luc@lmichel.fr>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@gmail.com>,
 matthieu@minio.io, Max Chou <max.chou@sifive.com>,
 Mark Burton <mburton@qti.qualcomm.com>, "Ho, Nelson"
 <nelson.ho@windriver.com>, Paul Walmsley <paul.walmsley@sifive.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, QEMU Developers <qemu-devel@nongnu.org>,
 Roberto Campesato <rbc@meta.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Shameerali Kolothum Thodi <shameerali.kolothum.thodi@huawei.com>,
 Bernhard Beschow <shentey@gmail.com>,
 Stefan Hajnoczi <stefanha@gmail.com>, Thomas Huth <thuth@redhat.com>,
 utsingh@redhat.com, Wei Wang <wei.w.wang@intel.com>, z.huo@139.com,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, zwu.kernel@gmail.com
References: <87a4mgp1rr.fsf@draig.linaro.org>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <87a4mgp1rr.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0162.eurprd04.prod.outlook.com
 (2603:10a6:10:2b0::17) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|DSWPR02MB11395:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e46cffb-8841-4967-150e-08df5522b570
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|921020|10067099003|56012099006|261026135527099003|261102123227099003|261021135927099003|261022075727099003|261021123027099003|261021133027099003|261021130227099003|261022115727099003|261022113327099003|261026130827099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|4133799003;
X-Microsoft-Antispam-Message-Info: D0b0KToIsIquEHLYl5W5nz43YaNpii+P6MuDKkWRtn5SIZqzFC5l290AZprgo/jiJTWoDEZnWbRzcwCrCgs4E86RBMFtV/xFoUXkD6P2wtHjMeAHHcP3BbV35NCQXDxcRe04NZR48V+Syo0UtOq70tWmVCxWDsHIPBh4r/enx6ZbMh010cAxp27O3AdFr1ERoPbjCDdgKdxfj++wi+ga7AKK2Bw8xnDsmz+Zo1bq/YMIaFU76Nyz67uXyeevrXpOY8eqHUtaKHvCFq6O0hvCyUTez0IiphT5JQHorC58BIBo6w4pB01YiE5NlaAIah1nKx3jLKdI5gdXA5jUEVsNlq0joveTmmZaYHRYH0gIQJ+o9HlRIhM8JqZ9nF67XRzo1uRJZhGw2RhRucgZZnq36PbKwd49sXVnMOEaHVN4LhwBe1tpjhB11FWm9rqSTsfJBgkAc9KNFjGi6Ti4s/3wscweUhG4attNPhifn1pxJ6ZbbEHbxH4tLxxDXtWqdEflo/81sUlZjkHVmH341GNtR2eOoW3jafp0y4kieuaajMvW9DDMNvBm7RnfRLFQSNj4PnGpvc50y1xf7DyMncC+5Bhj3W6gjFGW6laj5VyB6MrRNipflMQ5wQtCtMCac2jhziB1aDIZzOJvL8CHJZGPOCKwv1ZbqaAFPbSTW4tr2nU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261026135527099003)(261102123227099003)(261021135927099003)(261022075727099003)(261021123027099003)(261021133027099003)(261021130227099003)(261022115727099003)(261022113327099003)(261026130827099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(4133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NmlId3dQQm9WZkNiOFRpbHNFUmR4UVppS2NaZzFWWTlKVDBycVpwOEVPN0o0?=
 =?utf-8?B?K2ZMWDVZNmUwRUduaGNwQ3NVQkpyU1BQeGNLcnBuQnFpek1kdnd5S3VlQUVu?=
 =?utf-8?B?blRuWno4bnBYSmhJNlUrWFFRTGZYMDJzNkxEYjgrQU1wbG84azkyU1BxN3lz?=
 =?utf-8?B?QTd6Wkw5RXRuMGdXd3RpYzg2Z211aFB5T0U4RlNGdWhqeWpENHJQR1BNZVM4?=
 =?utf-8?B?dFZoQTJkVE0yU3RFd0J1WXNKZnNlcUZvcDlzbmJuWmw5MExzSng4SnVha0dW?=
 =?utf-8?B?TWtydUtocHBaRmpOTS9hM1JScVViTmRmQzBkZHdzeXVLU2hDRU9MWGNHbWh4?=
 =?utf-8?B?MFJEN1NKUDd1bUVDMk83Tmoxb1Zvc0xEY0JyRjNVMWJHVGdtalczM0ZRb05m?=
 =?utf-8?B?dUR5Q0EwVERkL3FKVnVUQy9uZmptRTNIWEcyT2R5amdJMHByRm5XNzB2WFl1?=
 =?utf-8?B?RkNmR1dsUG9zeE1wbkxDaVJObHhLSkk4YXVxTi9XeE9IRVdld3dIRWZwVVhE?=
 =?utf-8?B?QmxmMlcwck5aV0lteFMvUFpOOFlDSElLU3RXcU1XVlBmVC9id1NyYjJmeFB1?=
 =?utf-8?B?Y1U0Q1lqd0N3L0xkd29jL1cxZFFaOXQxWTBaaHpHZTFzS2twbmQzRU1MS29x?=
 =?utf-8?B?d05ZK0syVjdGbFpIMzRuUnNRcG9xY3BUTXJRR0p6Nm1kOHFJTG0vVXZKTWFC?=
 =?utf-8?B?MUhnRFZUVUpDUUUydm81dnVzQ0NsUTgxRjhGWVZzRFJpMXlEbDZ6L0MwQU1h?=
 =?utf-8?B?d0o2cFczTWZUNEdiNU9KRXNldUthb3NrYlhGajVGNVhxRW11RTRDQm1OOXF1?=
 =?utf-8?B?NWJHUFZDM2dwOWNUWlFoYTZieFV2Yjd1SjJkZ1E1YkovSnpsZ1dmdDlVOFE0?=
 =?utf-8?B?MnFMNXAwclEvb21Zdm1nVzlRVmFmb1A5eFRwWE1tYThib3ZnYk5DYkFMaC8x?=
 =?utf-8?B?MmJ0OVBXMEp0QktwRVpuRlBrRG91cDI0Nnp2dnlFaHZHR0o2WjZSbzN0Qno0?=
 =?utf-8?B?T0NqcmZDVG1NTGlma1VZZnVvS1RxUmtVQzVVWDJoT1NIYlpIMXZvdSt3dkdj?=
 =?utf-8?B?bGpzNTVXb3I3djc2YTFzOVFPZnJEY1l3Ykl6YmZPemxCYlYxdHY5WG5mdis3?=
 =?utf-8?B?VFRoMTIxU3BoV3ZwNUxKR2pXQzRQSm5sM1RVQ01UaHhEaFpNSlNzajFnYXNO?=
 =?utf-8?B?WmtNRTRFRllhRkpkQVFiMWN0d29IcmJGek93OW9ZQmFUak1BSjFTRXc0bmY0?=
 =?utf-8?B?aWUxSGpTWS9nRVp1RHJRbjc3blQwS1BBbkJPUm10cGpNTmU1aXZ1RG1GanVl?=
 =?utf-8?B?Tk9USFB4Y0RCMUErN2dybnNWWCsrczFoczZPWmpBL1JSblM5N2M0d0Y1MEYv?=
 =?utf-8?B?bzhnSXl3amxsMVo1QUV3ZWxKNmg0N1hXdWl2KzhLVEJjN3NBOW85S1ZVYThL?=
 =?utf-8?B?RGVjNTVNU3FnR2VWOGZ3UjVKcUZkN3pqRWVTRk9tNmRJRncvM281aDhhVldY?=
 =?utf-8?B?dTJ4ajFKL0Y5bTQ0cFBBSTdhOE9BaFRYTjhlT0VzKzVzcG9WUHM2dHJuZEh3?=
 =?utf-8?B?aHRPaE0zM0EyRWRHMHVlRTg5VUUrZ05nNUtTZTRieHJwZzFBN3JPb1BlYkRF?=
 =?utf-8?B?aEU2aEFKbUZBNDJVMWVzczYzU2pZbnY5TE9zbFVUanNDekxFUkdmbjIyWTFH?=
 =?utf-8?B?L3FyNjJGYlZyZEx3aTZzUUo4QkJFYVRGODE1alJKTGNLRkxzZnAxM2p4ai8z?=
 =?utf-8?B?UENPUWg3MGh4cnFoNWxWY3NRSFp5akllSW0vRmlXTTYxRzRwemlSdjhxOGcz?=
 =?utf-8?B?Rk1scmNoZTk3eHNMQmZYTnllQ05EenlmMkRWYVorUExpWlBQa2JaTkNOTVha?=
 =?utf-8?B?ZGNpK3Jyb2ZRWjR6SnNkNEZFOG1QYnU2U1JmejNTNld3S0Z6OG5pTDFQNkpH?=
 =?utf-8?B?MEZQWXZKa0JyczByeWcxVklaNys0OUE5cjM5cFV3TmdyaTFwdFhza1Y5THkv?=
 =?utf-8?B?eUZ1c1lwM2FGMjUxdUxWTGNaaFNMTHQ3MDhGajhSTElIMUZMR25PTTFhcEdF?=
 =?utf-8?B?NDlTUHVCcWhHMVpsS21oTUk1NHhXQmZkS2trbkc0ZSs3eC8wb2lxbDdLUW51?=
 =?utf-8?B?SHluSkorUUlHZG1VVnBnS1cva0N4V0lrMnNodU1RTFU3MERVdFQ5WEY2YmJh?=
 =?utf-8?B?M21TbEVNNm55UEEvWXNvSW1WNmg5MUlaNGxPQlIwakxpOURwWldEY0w2ZFZP?=
 =?utf-8?B?UFlYUWYrOE5tVndlZm1jc291SGRLbHFUNmFmYUs2MDkxQk1MeGpqRlZhTm11?=
 =?utf-8?B?Q0NMemR5am8xd25ySGEyUk05Z0t6YW0yYXJweEo3aU1ab2VHZzBnbnJrZEJl?=
 =?utf-8?Q?dUfRXQ1Cd4n9lJXo=3D?=
X-Exchange-RoutingPolicyChecked: mYL+QOxAX9qKoQBVBJxnZwk51QjBd/00LIxYSA0ybBXv6i75k/rTVasrpko5IIPUrOZ88ti+n3Ep4IF3ixZZvVTI1sZp8HUHenyuudvX4FJ9UKd/OWIA+6LoIxTK0NKcaEFqjnTS+QfZ5J9pmA3B/AbjjqErPnVfoM5bsRx3CMrCc0RFQEd0JNVljACEYD4DnwabglAWdFlL500l2JKlWwCOOw7BfVyMX1V8CXG1qAgar6K88frXAZ6XWh7GDay+RIqz/lnu+WQ63FRUX9HWuEPy0/g+rfU2DqKollnO6QxgbRUbwojCkzFkQsYbD1R9HU5UeAPW/HLqyzD2AcFllQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e46cffb-8841-4967-150e-08df5522b570
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:27.3511 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /AddaF6vGAK2sEDupC7pl+Ju4ULFYhrXGN/E/hpHGbC1m1qtJVshfKDN1oOOJZraURyaqB/zVJlxHQKcpbBm+dl/QMD1cwEov+/PLsSPh8s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR02MB11395
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX3q4cmnjFf4wP
 Vz9/TwAtwCanZkMnt9iGsHLMEzsJI1lZGEHVt58HXlRNQxygNBLgk+W4UsiMmZDNMhSsdEtuG0n
 qqICnkTIuwr5KTFSyXj0QJELSMk8it/UFUVK6iKPR3Ou7qkLE8Zn0K0UewilogwydZ0MIcIKAqw
 ayVvsDgkFTsHDMMzuYFlM6A5wcEE9gzea+vc2o6r3ZeRJuSy4S4YZrKYhccWT8c0YvpHBEXKSWA
 9WuqmdXXtQmfAxIT8sNp5KZrh8XrkocJPgc71ZdZChvH01G5FIm4J4O7r6G2OhLg2exNJLF4Ah5
 H4I0H5ATYSlKsXFsUqqdI08vZ7zcpvhyIOurzCnvdL+NWQDZi/EoJix4qA43UBoYcwndrAEk2RG
 rFYkAZ5WcbWeLccdhDRutGMkekNSLcjlKx4iBBQ8xGRxbVmcSV9lxhmnK8qsXPgs33KTH2YXtTg
 HD+npERYpHnnG5V2HpA==
X-Proofpoint-ORIG-GUID: Qysc79g7AROCPvSklV5XudwgY7umoifB
X-Proofpoint-GUID: Qysc79g7AROCPvSklV5XudwgY7umoifB
X-Authority-Analysis: v=2.4 cv=N5W8hG9B c=1 sm=1 tr=0 ts=6b17f121 cx=c_pps
 a=8GUEKw2+KaVVFl2EvWA7ig==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=nXA5WNwiAAAA:8 a=8suo1m-E6VuKn7er9ecA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=fGr-7aqQv4RST94IA8XU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfXyBxlXRhHEFnM
 VeHDE5Bo5twEMBVLzJBtlit0mTSGQmc4R5HVSvhuqnvPJriYxYhw8Gatd3051Mb9bWHCkeqvwMg
 6Rt9UXgE6PSXHkCq5ab3iITjxUZ9ZWs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 09:20, Alex Bennée wrote:

> Hi,
> 
> The KVM/QEMU community call is at:
> 
> https://urldefense.proofpoint.com/v2/url?u=https-3A__meet.jit.si_kvmcallmeeting&d=DwIFaQ&c=s883GpUCOChKOHiocYtGcg&r=c23RpsaH4D2MKyD3EPJTDa0BAxz6tV8aUJqVSoytEiY&m=AZlJkpbmzDDlYHV6bIixPH5ncBVcn8lFMtCgXr2KLPH66k8xTJlKdCBJYAD9Auqm&s=A_AQKqMySF49fYrprT40x2W-mjJyCHua57nqf7KQXAg&e=
> @
> 08/12/2026 14:00 UTC
> 
> Are there any agenda items for the sync-up?

Hi Alex,

Is it worth a quick discussion as to the best way to handle the 
Resettable interface conversion patches?


ATB,

Mark.


