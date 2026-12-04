Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DEC606A69D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=I85lekoo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZTux-0007cM-42; Fri, 04 Dec 2026 09:05:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xZND1-0004fi-UD
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 01:55:55 -0500
Received: from mail-centralusazon11010029.outbound.protection.outlook.com
 ([52.101.61.29] helo=DM1PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xZNCz-00019t-FB
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 01:55:55 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hm2uTvpSZ8l8WorDDVtjWZ+KuH2YVHd3YXZ6HMeERpsI0x8AgYwsGhwS4D1c2iqdS8EZv0XjBW6tV6CVKK3GV1FpN5NUMgy4Uvck8FY5OZ/N7J/wZurP8naZxBsr1OaZ4qdRg3NsJMQiWWkiHcrhugX5k624cTlIBkVKtysolkhHntA1vTXEY0mcjc2WeGID6wNcGReHV9koBCU94SpmFQKgJm3ZB0yvSPQ74EdLsLus5D7F5uuPqZH148dNXDIneRauHVe7Ja60233EU7dyGXiI/+bJmPmhcM928aMTT/fquUm7NmCTv/FmxN/erv9YwjijZKmwFDPlZUWYtv1FRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LwKBz2A/MyR/9295hnV6Tlmarmu51KtyEMDIPRuqnYE=;
 b=LppYl/t/ZzYoOJVMmeWVlUUIJGXSO9hpQ4EFoLYFQI01wo47FlhLcPL3RUTraUUO+fjjSsC8TwIf3fW3tYB3qlyIA50WPB+YdermlEG6gBWTwpX3XTdgTYP8Rtkpm/NxiviGWX9cYrjKD/S3+oyIeDM2whSdfePZzvDnVxkn8jSLi259Lasfa0QvPHE3dLEK/g3sAo/zVW8Ikf+8MnVgxjLD9fJqKJKBhtSf1DiYEF+N0duFwUgBFC6bVqg/91zF1oUnydb/ShTupq3SVMdedTYEdY69VNsG3bdfvU08+e8xSxF/dj1WR5SvPl8n3qtllTd1uW3j/9/NyaPiL0db2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LwKBz2A/MyR/9295hnV6Tlmarmu51KtyEMDIPRuqnYE=;
 b=I85lekooztqpIyz33m0RDrOAjnSUoVtjxIWHcWFc6Nuobb109z2svQTOtCikt8PerfQRDHnK1gdvWk6vKHHY86ZSoaQutAxzmo+OY53Uif73/5KkwL2dPeJm030j06nV57HQt4SU4hxQbYhsVC3mvR6HHXz4umZ/+La9m2Nwcm8=
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by SJ2PR12MB8980.namprd12.prod.outlook.com (2603:10b6:a03:542::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 06:50:45 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 06:50:45 +0000
From: "Huang, Honglei1" <Honglei1.Huang@amd.com>
To: "odaki@rsg.ci.i.u-tokyo.ac.jp" <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 "alex.bennee@linaro.org" <alex.bennee@linaro.org>,
 "dmitry.osipenko@collabora.com" <dmitry.osipenko@collabora.com>
CC: "mst@redhat.com" <mst@redhat.com>, "cohuck@redhat.com"
 <cohuck@redhat.com>, "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "Huang, Ray"
 <Ray.Huang@amd.com>
Subject: RE: [RFC PATCH v8 0/5] virtio-gpu: Add userptr support and ROCm
 capability
Thread-Topic: [RFC PATCH v8 0/5] virtio-gpu: Add userptr support and ROCm
 capability
Thread-Index: AQHdgsfULc5GcEfgNUip+pJLL5j6DbdMcZnQ
Date: Fri, 4 Dec 2026 06:50:45 +0000
Message-ID: <CY8PR12MB7170465930CEC36CC9E71056D94A2@CY8PR12MB7170.namprd12.prod.outlook.com>
References: <20261203014352.1792475-1-honghuan@amd.com>
In-Reply-To: <20261203014352.1792475-1-honghuan@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-04T06:49:16.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY8PR12MB7170:EE_|SJ2PR12MB8980:EE_
x-ms-office365-filtering-correlation-id: 7109ddae-ea09-4f2e-ad19-08df51d2ec27
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|38070700021|10067099003|261026121527099003|56012099006|261026140227099003|261021123027099003|261028144727099003|261022105027099003|261022113327099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|11063799006|6133799003;
x-microsoft-antispam-message-info: DlULTRhQDe+xAhW9hwMcCoRSojyJxVh+xz6P0RaXv3T3Tu6hB6KsPrZeL2JZF2BVJjkykrKRMBpxdzfluuvFnUjmjDRtZaBR2iZlULdsXyHDJHYE8fekIxQkw93KuEAy84OeyPgONzeHzLBWvcFhD6R0kLHb4uQVxEmDFlDzZk0m3+qLbBa1paX/D0tFlzJI8kdkRVgogOOnUB4DS0LDGnBjUCcmTuTv3/HfzYu2RkXgE77/OkdLIu24whNvgjlCJySWGpT2YzHNd9pzE2/8yzGmdO/wBvFpTO5jkZ2gxVDofCu8p3La8kX1Rqk5fI8vtKpfKgHcxT4QibBlP2JteecPEW02EMOy/dsdoG/tcLvFDLtzoVtY2L1RcFnmod/M0niZL2/aw7NC8l9u0Upm8WwsrY/0Aei0wMkaxkd9zYJ4CsJAgN5Ml/xAPbZKInTGqsMGTSYMmEj0aUhNKoicEojKUcnZZURBEySvBeWFW9VSQris4OPCO/KRpR25Jx/oAJEIfnVOy5hoUpVi5QjzHVxhoCbZHhqxYt9CdS5LvXROJRwxxkLUxg/SWc3wG5E2mLh0sMoKEDj2nUrx+y043dQ4mrGPrpSe339lG+sRReOJOHSb6mggiVMqrZjUUHd0KTSDazioZO16ArK5zFlKF977Yx0KhXp2I4nV7q31eJY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(56012099006)(261026140227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?fvpq01fMNeHjeyfkDcp0GYc3q1KdWJXXaxUwJPRK6Wa3Z5ySKpw8Ok1SeZ4z?=
 =?us-ascii?Q?g+1fLR8X0pAWJJK1Qgse+7WINvwgXX0U/Nkoe4ZGCNLFMiEGKlydyhM7/00R?=
 =?us-ascii?Q?pHwRyYtdX5HJobdld/T+Qe7VU4zY/TBsKY5svB9Q6HqWpyUycjTQKSRnA3wu?=
 =?us-ascii?Q?YRAYs8YoR5lAvdaEPiBSjXm9lOcJGqY32NAMJEC0H156lTw8ugoL/Itd59ro?=
 =?us-ascii?Q?G7qiUDB7M/DxlVsxRG3ksKfAwrG6Z6X8qGoymBKqiPEwsrT7xUPlcKthnMnh?=
 =?us-ascii?Q?uvA4ozUOPIWaihSL4wr+Zc8EG7ISt8FNQWBmqWqkfssw2FOwvkMAEPfmupr0?=
 =?us-ascii?Q?SMcaikCu1FSm7kZ2+n+Ze+NVER2KZ1GGkykLnf0c2bqM+vUIGEYiTqwFRKd6?=
 =?us-ascii?Q?Yen+CysDMV9ZKz+1a4OEPgW8xHL1E/PpLUn7Gz4bUQa3LRRn+CKLcfVaWvM3?=
 =?us-ascii?Q?ACN8G4H+mcqXWFN5EPt9fAEcYUouHn8Paw1U/khuxOxOBVtQgQGncyBnwJIZ?=
 =?us-ascii?Q?thnjomYnNU4hk45KNXJ/ewqPMSOmFTP3StlfLFM1MTUG4um3gGVCc1OWfgx4?=
 =?us-ascii?Q?oraTKVOdJT/mZBIXUjXUnNJg4oB/91fcLKRlJ/U62eOj8GAHiW9lnOQTLpBS?=
 =?us-ascii?Q?DoUHZC6amAxW1+1NBLIcSv649NEq/Syg2BhWqjYzGslVPKLafVM78X/jAmOi?=
 =?us-ascii?Q?6riYD9LIEiG4uuVdtZMho1pueMEgX5ZtCgxkevJLFD2bvox+aFrcAf7RpqG8?=
 =?us-ascii?Q?N9qOohaWS+xvnuNIeX0JILCp9/B6zC5jF9a3LGIj0aUwp5QHxWan8f0ixArl?=
 =?us-ascii?Q?t7dtyF0iEfOUGDZYdePY2V0jdhd5eIF3Ddy1I9hyBYTrLkIF3eFhGPFbogDT?=
 =?us-ascii?Q?T7ycJ97/hipaxK451yXpaz0Wj5WH4e6CSrHehdvKwNaxtgettyXUrQgKl1P0?=
 =?us-ascii?Q?l1Q3EOOFH3P9UIiaLzJOl6tSOrvthvVN03QnW9gCzfk2OK88dHnQLDEAxGnZ?=
 =?us-ascii?Q?Ot8yyC+61mRqokUsuyfhxm8Xs9Q9ALgfFWocYif2COsLUd37cxham2umKe4p?=
 =?us-ascii?Q?3Vj2AUdjXR9obw9YOmUZV9f8gH7Ohxy1GNG/7QHIlQYBONMEq7VlMKhxKYoX?=
 =?us-ascii?Q?wDr2BAFmbxyDKJopYVqvTFfoOIBjjLeuwpdwY4wCvSCEZnPNcUGIBjsVbHEp?=
 =?us-ascii?Q?w9Pe4ecy5Xs5WNaZbbk8BAWQeaYGePiQUeK7zVgn1tea9kEULXxbmOYkOgK5?=
 =?us-ascii?Q?Li4cFMB0MDmdwjelVP44m4wfuF2j1/rw4M7RAJnd+6mE+PM5UraadaoDITrx?=
 =?us-ascii?Q?MNKUF7FfoRtjC/q5P6XLtwsplxT9/List6fA3TNgBFEQs6IxRqjbyOxvFxmv?=
 =?us-ascii?Q?2xUN186dlltV38h9pzygs5o9//HHBgfPaYGicNUj4zVM8bXLyM8lubDlpitB?=
 =?us-ascii?Q?Jv/Gt36TKp5XueuudvGbPYPa6LQpBJ8sz21slaiY3WO+h3cJBM8jJCh0h9pF?=
 =?us-ascii?Q?ak3hoqq41tvueFsSC6vv7JELMAb0NRLjU/IUOe63LO+833PsYRQFMX/HxzY1?=
 =?us-ascii?Q?oyIrq6MCSrA602hPZUpXoH97Ss9ZH2Pc/b5CQskFaOc11zqhUp1e/KtV+pHm?=
 =?us-ascii?Q?hD3fwryTAFwGHUP1IW3IzeDptaE+wFaxXfRIqGqNiq/DMhDoXBXlwWDwFg1x?=
 =?us-ascii?Q?6r8JvPllpaE2E9VzbTpd26IFGasb5GgRS8+CbWi3hV5FBBBD?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7109ddae-ea09-4f2e-ad19-08df51d2ec27
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 06:50:45.6244 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GnPwx07I74yF0e8cV5FdHAOMUbzwfl5Ttk3dqweIBf5HKEhdnrn6SN1o0oeOeRpRJo24KfynpdDwSbo7W+pPqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8980
Received-SPF: permerror client-ip=52.101.61.29;
 envelope-from=Honglei1.Huang@amd.com;
 helo=DM1PR04CU001.outbound.protection.outlook.com
X-Spam_score_int: -22
X-Spam_score: -2.3
X-Spam_bar: --
X-Spam_report: (-2.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 04 Dec 2026 09:05:38 -0500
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Hi all,

Please let me know if you have any review comments.
Welcome to any comments.

Regards,
Honglei

-----Original Message-----
From: Huang, Honglei1 <Honglei1.Huang@amd.com>
Sent: Thursday, December 3, 2026 9:44 AM
To: alex.bennee@linaro.org; dmitry.osipenko@collabora.com; odaki@rsg.ci.i.u=
-tokyo.ac.jp; Huang, Ray <Ray.Huang@amd.com>
Cc: mst@redhat.com; cohuck@redhat.com; pbonzini@redhat.com; qemu-devel@nong=
nu.org; Huang, Honglei1 <Honglei1.Huang@amd.com>
Subject: [RFC PATCH v8 0/5] virtio-gpu: Add userptr support and ROCm capabi=
lity

This patch series introduces enhancements to virtio-gpu to improve memory m=
anagement and GPU virtualization capabilities for ROCm (Radeon Open Compute=
) workloads.

Usage example:
  -device virtio-gpu-gl,rocm=3Don

The series includes:

1. Add ROCm capset ID 10 to the imported Linux headers.
2. Enable ROCm native contexts through the "rocm=3Don" device property.
3. Replace the qemu side 16384 entry limit with an overflow check.
4. Add VIRTIO_GPU_F_BLOB_READONLY and VIRTIO_GPU_BLOB_FLAG_USE_READONLY
  to the imported Linux headers.
5. Advertise readonly blob support whenever blobs are enabled.

See overall detail in virglrenderer pr [1].
kernel header change patch: [2].
Virtio spec change request: [3].

Changes in v8:
- Rebase onto current master.
- Patches 1, 4: generate with update-linux-headers.sh from [2] (Alex).
- Patch 2: add Dmitry's Reviewed-by.
- Patch 3: check entry array size overflow, not a fixed limit (Dmitry).
- Patch 5: advertise readonly blobs generically (Dmitry).

Changes in v7:
- Replace the obsolete USE_USERPTR=3D0x8 / USERPTR_RDONLY=3D0x10 header
  definitions with negotiated BLOB_READONLY feature bit 6 and
  USE_READONLY=3D0x8.
- Use ROCm capset ID 10 rather than 8.
- Add readonly advertisement for the paired ROCm blob backend.

Changes in v6:
- Changed to RFC status
- Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature flag from patch 1
- Added VIRTIO_GPU_BLOB_FLAG_USERPTR_RDONLY flag to patch 1

Changes in v5:
- Split userptr header updates into dedicated patch (patch 1/4)
- Extracted nr_entries limit removal into standalone commit (patch 2/4)
- Split ROCm header updates into dedicated patch (patch 3/4)
- Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature detection
- Keep ROCm capability support with "rocm=3Don" device property (patch 4/4)
- Change corresponding commit messages, change corresponding cover letter c=
ontent
- Remove RFC label

Changes in v4:
- Change this series to RFC
- Renamed HSAKMT-related functionality to ROCm for better clarity and
  alignment with the ROCm ecosystem terminology
- Changed device property from "hsakmt=3Don" to "rocm=3Don"
- Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
  VIRTIO_GPU_FLAG_ROCM_ENABLED
- Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
  VIRGL_RENDERER_USE_ROCM
- Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
  VIRTIO_GPU_CAPSET_HSAKMT (8)
- Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
  another thread

Changes in v3:
- Renamed HSAKMT-related functionality to ROCm for better clarity and
  alignment with the ROCm ecosystem terminology
- Changed device property from "hsakmt=3Don" to "rocm=3Don"
- Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
  VIRTIO_GPU_FLAG_ROCM_ENABLED
- Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
  VIRGL_RENDERER_USE_ROCM
- Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
  VIRTIO_GPU_CAPSET_HSAKMT (8)
- Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
  another thread

Changes in v2:
- Fixed error handling bug in virtio-gpu-virgl.c where the return
  value check was inverted (changed from "if (!ret)" to "if (ret !=3D 0)")
- Added VIRGL_RENDER_USE_HSAKMT flag initialization in virtio_gpu_virgl_ini=
t()
  when HSAKMT support is enabled
- Simplified blob resource creation logic by removing complex conditional
  branching for userptr vs regular blob handling
- Updated commit messages to reflect bug fixes and improvements
- Added references to related patches in Linux kernel, virglrenderer, and
  ROCm Runtime components for complete feature implementation tracking

[1]: https://gitlab.freedesktop.org/virgl/virglrenderer/-/merge_requests/17=
08
[2]: https://lore.kernel.org/all/20261202101658.1209083-1-honghuan@amd.com/
[3]: https://lore.kernel.org/virtio-comment/20261202095728.1127178-1-honghu=
an@amd.com/

Honglei Huang (5):
  linux-headers: Update to v7.4-rc2-userptr-v11 for ROCm capset
    (!UPSTREAM)
  virtio-gpu: Add ROCm capability support
  virtio-gpu: remove the artificial IOV mapping limit
  linux-headers: Update to v7.4-rc2-userptr-v11 for readonly blob
    (!UPSTREAM)
  virtio-gpu: advertise readonly blobs

 hw/display/virtio-gpu-base.c                |  1 +
 hw/display/virtio-gpu-gl.c                  |  2 ++
 hw/display/virtio-gpu-rutabaga.c            |  7 ++++++
 hw/display/virtio-gpu-virgl.c               | 24 +++++++++++++++++++++
 hw/display/virtio-gpu.c                     | 19 ++++++++++------
 include/hw/virtio/virtio-gpu.h              |  3 +++
 include/standard-headers/linux/virtio_gpu.h |  6 ++++++
 7 files changed, 55 insertions(+), 7 deletions(-)


base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
--
2.34.1


