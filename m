Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F7A606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 17:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=Rhan904O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZtra-0002qS-Tx; Sat, 05 Dec 2026 12:47:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZtrX-0002pk-3i; Sat, 05 Dec 2026 12:47:55 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZtrV-0003Ih-0k; Sat, 05 Dec 2026 12:47:54 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y4FGS3bMXe+fUb88RKl0FzwzBoANBYYfa/WMDRPDI2wFOfJZObcBRT2kfha4Cc/rn2AtVDb3w+M4imxK/pcyslGBmdXK932X6kdH6ZzSSRAvVZJhBFdXgcy3hZU8s/jtYhv1UDagA1HE24VLx8aAUPGhaFgog1qorWZjgOoI1ZGrebo6pD0ZD4F7mat6lb1tnDFNMQ/zVK0pDmY2zveMFe7Zf/kucPYm4xBtgGTGjz5asuwogjtTh2fQAE/x3Xkfj//bGQHXvv/tkk2nx43FmmLHuE3qq9i/A2E0Ro9jYut+OWelGVnBaA0pyrl33YC3VKTyG5dAdeZGudoZ1AWjrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ItD5cZDXVsg9kGGTlrvcmI3Ix0ijaTNMMsemWrPy7Pg=;
 b=Z3J5NT8y/IvHU8HxGjFENAYGNM+yfbYe6ZYl5SiVsr/mbjlLv2gczpcrvnyjqzCVGWv9qb1HtaYZVVgiIFrPcSs3Jlo3rPtttQ/XEu7G5j5Pn+D+kf6XxYQckFdKObQ0JdJ6mW8vwSjxvqB0HEzFQ0/F+LrA5wepDDbQan6XdvLsr2GdWK0BHxC8gQsu3zinbDYNAuBKp2zC+vzrbH/n3p2Cbo7fXWu8bmnaYB2G87NUM1EVImC19hV2elrokJ52xwwc4YRhS82qBkqw7xM4nU88ZqqWWV3H7uAx+HuCD32KEDLiyjT44zOqRuEjA86LAFBok2dRxjrFOg2yQyXLrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ItD5cZDXVsg9kGGTlrvcmI3Ix0ijaTNMMsemWrPy7Pg=;
 b=Rhan904O7/r/zo+iUobk5CNkE+E/r5dhO3adh/ORLEpEdrNdkRlP0Z48d1wiw0oq1bBEiFuW/f9FuOt9DZiyuxb7lpne8j/oxKhvflYdsRsgV3Tt4bv/osb5/GPhsl8WQ5Sl/F+veMov/l0nitwwFBcmgtclE+h3sbxJd0T82yWI7814lRWKZlSQMG1AKB6pZnnvf0HW7nQqmcLAvF3NTqtHrNStRsQo42RAuxpPXiVSwWdaKZkXAVBl5oQ9jipzX/C3jB4tftxVFenvCYs1x5cUgNJJmN3ZVImh2fL5hadN3c113RDJNWFznSrj9ydhtQ/v2tcZPB+kzLTPA+p1bg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by TYZPR02MB6814.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 17:47:45 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 17:47:44 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Jason Wang <jasowangio@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH 0/2] hw/net: cadence: Fix GEM queue masks and interrupt
 acknowledgement
Date: Sun,  6 Dec 2026 01:47:27 +0800
Message-Id: <20261205174729.193108-1-bin.meng@processmission.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0143.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2be::9) To TYZPR02MB7121.apcprd02.prod.outlook.com
 (2603:1096:405:2c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|TYZPR02MB6814:EE_
X-MS-PublicTrafficType: Email
client-request-id: 35a30136-773c-4027-8f40-dde718158b26
request-id: 4bf12892-7465-4234-f499-08df52f7de0f
X-MS-Office365-Filtering-Correlation-Id: 4bf12892-7465-4234-f499-08df52f7de0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|6133799003|261009223027099003|18002099003|56012099006|261021121427099003|10067099003|261022075727099003|261102123227099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: IYvx+9uCZeMX3TSQKIbDOlHkhSReVr0a3c87r+wW+CUhXwa+DJ8oQ4cwXdcKMNdMS/e4+iYXCiCCNkdixssLx9PEAEHCW+stAZjDYMaWExcHKKMxNHrxoByulwUJ1ePyEukNJvLUUUkkp0SHs4NcGhBG4V5C6//EvICYncfdQf/RSen1bgLA7Ule7IuyD8MXzRgVhIZWxQ0nE5X+4SWz3ubvTBJ2KA6i3HmF6YdoF2zFe3wKHUMVHyu0T2jO9Fb3FlQ799qbd8+Og6zKrUyXP2i5v8b85r4IwoCZPOrBt3TsG9QBgjPlHZwAbViN47EVTMaQzi3sNoZqBXbwqFRZpFSIDMDCRHxmaDP4nw1A7FCRJfUl+4In8Sc2lodxWED7UNmlDBViLu7Rymz2kCVEblBYoQzRzvUn6cYO0maki6G94v1sr3HeUm5MZdK26nRWe5zoO6Y1KgRUeVS1mrehWXUdqFST71f2u7Bt3vemOMPqaysdpk776aEnJ8xJQ3yf6PkD40FBfvEgZLhDL6YAb8br657UE1qdmynWGO765c2AC/vAhsZk02jNh4W4i32f7FzOhIwqmK8FY50mSPl6aO2TesgRAa2OsAz0/yeirM6zJLAss+yEaap/w8XZWu86jiRTFhhQbRMHb1GPY/YGZr8GUb1610cT1nR0dQF8Mj4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(6133799003)(261009223027099003)(18002099003)(56012099006)(261021121427099003)(10067099003)(261022075727099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MApUq7LBx5QkDUNv42gvpuG3B21fJrY8KRIukpRHOY1tbYmuMXzWhRsVpcPl?=
 =?us-ascii?Q?dxeGSbSrib4+xM+XHjtrw6fAk4zu3phQBYNuaQD0yhWjZAaOelrCJwsRXVY2?=
 =?us-ascii?Q?4S0f5WtYJcuHOl33146KCBHSs8iV6bIbZFurHCR3MTGFLhw1+TGrX6jNE452?=
 =?us-ascii?Q?dRXxObMOIo0r02dL1/hPafgU2Y4crjtp8YVKAXOZGBmIuU9q4dcQ3ZFU96aH?=
 =?us-ascii?Q?ISj/X2Ngtyiu318FjXwO2T7IHYM2ejc3p7WSDGekY6J3QKDDtBKDSmwmrTCY?=
 =?us-ascii?Q?bsyuFiUm15AT0FEDrxdI3GwgAYRxR/8GmdBP4rZNPh56csKexsD3q7s49Owv?=
 =?us-ascii?Q?dLHvLAlayenhIRYcaWebES/tx2KQ4ZkyTkb/hCqZp/V2zEWLMa4gsP66yZyy?=
 =?us-ascii?Q?KZ+GH0d3nwensrYvYVeX1f/w7hrfwZ0xB3XxdYwf/+F3DkN9TZoV6aKo4rTn?=
 =?us-ascii?Q?HrfxeBMayj6qjeWgM6ZRXWdSMFG8aKGT6E7CK6XympG+cNdLtzudO2OsPYMj?=
 =?us-ascii?Q?9Q0Cf3Hs5crYKO4zWGH716mwcfqzvPIRuh7fJoYYpptE2QQYXDy/dAhDfQXs?=
 =?us-ascii?Q?+N7fbyOBeudNpIhxTUx+NMALkswokQsKy5z6lfd7bGs+6u/ct+JbkjXqm5SV?=
 =?us-ascii?Q?rc0HW4sJJwNdru0715QWbxSG1okz5QhwHU+/AC/4ml56jdm0yprbuefj3dNd?=
 =?us-ascii?Q?pH/DgvGqV1Vo1xvGsRtgVG8KlBbLYvH93BGrq1Zev8dI1PkbSeMlSAd3VrFt?=
 =?us-ascii?Q?g8uV7plFam9HXEMNQmRqENG3uxJW5tWTaHDtFOq9VWf5HXGRhh13CkSLNfSR?=
 =?us-ascii?Q?vWCH9EBdJw3d36yG2UdtvUhhH97bFxJMbAXVNQfJRovzD8Ud7EW43/uXWUrh?=
 =?us-ascii?Q?A/0pXsclVOmwgSGzRgeiZkMYtnf+KJ4PaAwZVtW3xPOy1Qe65N/iFKJMFwyS?=
 =?us-ascii?Q?eurho4k2654amPhDD/XPx9DnHqRmELP+VZn3xBdQ8784ZvqTNy8anMVhip13?=
 =?us-ascii?Q?p0MYkMX0PYZaZ1BAUzmc8tjwWO0oCHZTn8w94xlhHc+z+m8u7TxKAb/iISZW?=
 =?us-ascii?Q?A2nN3YHTXqzfl2yCiw2amqi5FRZ3n9xjgS4KIBAmEly7zYdUIs6D7iS4ySiJ?=
 =?us-ascii?Q?VSzgLHMoOpiTr2fhwCgV3qwFsCQP1Cg3HsV3d4joh7h0qfuThQ53dURaBo+0?=
 =?us-ascii?Q?kTIzKGh+UWHsC6cGmvO6+s7xlpM0ppzDHBR5qL1faiZvvWmxHAvCN++6wVe2?=
 =?us-ascii?Q?LdlmnL1LnTXF2l9jTeopO8cvu++4uJ1fzKQUXO1uH33N6fxnLK++w7HbYP9I?=
 =?us-ascii?Q?0w/dgqAcLKm+gw0LsrZhlk7KbYilVdb3dcDPSB3Et5NkUqUalvYH6SV4TMoP?=
 =?us-ascii?Q?eA3ZWfTOXH3nf96i1xxjgm//pbMsqDqL60d6HdVbmGpZQxvZXxIom5F8ZspZ?=
 =?us-ascii?Q?BaUFshXutnOt75lQTn8XesoCEsDogoMU+GJIlLrMxHrwe53xtw3PWJpBBPQu?=
 =?us-ascii?Q?WQzgC3+eVwcZp34Zf/6zkCEEEfTb84PaYqb2tVcIaE9WrUgo8IHqolC5E+7h?=
 =?us-ascii?Q?Saag9vrpCQbavlRcVCTf7rIevPFZn5A0PTW8C8jFOvv3SWgI/NbFw27d0MW0?=
 =?us-ascii?Q?7yilK/FPj14yMMClsnjYPpUNKLWKqhysNcsG/xN5sXrssrVN7tVCvx5wETIG?=
 =?us-ascii?Q?7M9toWkXKI5ItyCj5k8rirjrLHIGBuWGpnW0XDWIR2RQIJUpH4YAmoOvHQQJ?=
 =?us-ascii?Q?NwhUu8QmcbEpb3fvNrJKb9Tw8L7xYNs=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bf12892-7465-4234-f499-08df52f7de0f
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 17:47:44.8468 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: su41f24Tee4n+mjVLGeu7AaQ9H1MMBngpuCS+DaHa4OQlBIuLLvz0t5E3dw0HmtJfNFZA2PNZpc+3OO5t/3HccCT8gIdNTsehzqECxTOK8Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR02MB6814
Received-SPF: pass client-ip=2a01:111:f403:c40f::6;
 envelope-from=bin.meng@processmission.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Queue 0 uses the main GEM interrupt registers. The first patch fixes
the queue count used to initialize the register masks so that the
model stops at the last configured queue.

The second patch makes interrupt status write-one-to-clear by default.
Drivers can then read status and acknowledge individual pending bits.
GEM integrations that clear status on read can select that behavior
with the irq-read-clear property.


Bin Meng (2):
  hw/net: cadence: Fix queue count for interrupt register masks
  hw/net: cadence: Support write-one-to-clear interrupt status

 include/hw/net/cadence_gem.h |  1 +
 hw/net/cadence_gem.c         | 35 ++++++++++++++++++++++++++---------
 2 files changed, 27 insertions(+), 9 deletions(-)

-- 
2.34.1


