Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B976A606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=CNzPvBEc;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=kBMLaLkM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayj6-0006qs-0q; Tue, 08 Dec 2026 12:11:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayco-0006Sj-RL; Tue, 08 Dec 2026 12:05:14 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayck-0001LR-Bw; Tue, 08 Dec 2026 12:05:10 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8El5jH3650365; Tue, 8 Dec 2026 09:04:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=dEuTbG8g9+qvFZnH8CANknBGTSW4NzK2OhsQ3zl+y
 Ps=; b=CNzPvBEcB3UBVG9F4SG/5CBZ1AA7H1WxgNWjbYvOKnE1xT1B0Z+AUvYd2
 vPYtzZFZZqmh6KsKY/KjiS7hYW8XqYabNma5mOhyT5UaAl5067LE3aEggU9RAURX
 gfXF16xoy2C71KxFl+V0cBaI2GMvC1UXoPyk81isg8FGi6jqzXDIypntk4MSTslv
 zgur6o1w3CrSadNxDZarTvI1n+0M/56BhkASnGFoH2mlfaptTPEfLpoiLw2/ZYA+
 ghGpCSooI55qZMUlC+xEkSzhdevNNSTLKEConTn0HR0omraQvBAP9ExguRG9an8o
 +rvBPMuyscnL6pJfAIfdqW7jVEBDw==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11021133.outbound.protection.outlook.com [52.101.57.133])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jednuhav9-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r7nkIWy3QDXtsvpTMWZ033mBY5Nr3pgyyer1QPfdLUt0/bnIbv+qhlarKx8JSZznKr3igJP0EjtWUfJY1WlbMGo9Gx0kMGltpdiojwIbfspKrfJ6zQGwr9BwIEjEm6rAKWfQQ3Axrn/jCSSd2NkB5V4pi5HhHasl0atyIfcnelC3RMuDJww+DRBy6M4GN9mFv3uv7Kh071bzLJ2bk51muAXwq1fPlYTJdLSqAychsZzAa6eoTP1Pe6baVg4JWRvbKZyVSF9hmDv4Y9ONPmCG31w73+oM0BdERHdvFBG5nYFGnFrS/zamABb5AdWSRHAYK/xIOkUNSoAgRRcAHB7N3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dEuTbG8g9+qvFZnH8CANknBGTSW4NzK2OhsQ3zl+yPs=;
 b=rBYYI0GToD+eTBROH9nXBQNRz+XMrr7YqqGZ95U5SjI0mN34UPQy0j5EvXBQRmCnqoQdIDMhBu7f6y0pjttzSTrm68YwXh9EaFKEk+qWfT3NiHPEJScC5zIEYeIej3VtwQpEhFJE/gsi/j1soWd+5U0wM5538/TbrkLbhk+8XGdZSXWoEaiWe+hMENXQp1UqRsU0PiTF0RqfDU60vJmuckOKjFBtV/ZCjR8gbsLMlMJ7lgSEHp8tJPUMDKTDDtdOpxswTgqP9PPI/VaU/An7udbjx4TpJo6RxnphmYQQYLq9rOj0QYWlXIGH1EJ4Bxazka6KadTajO2cXHE/11VQ2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dEuTbG8g9+qvFZnH8CANknBGTSW4NzK2OhsQ3zl+yPs=;
 b=kBMLaLkMqdsBDxFI0AO7jF46z3/G/3jy5XkEcF+pQIeeY5xaAwR3bgEp432NKUJlbRitUUFeCsQzGrrcZLMV29wJURXk63bkFY/J50OZL/drqGWA3O+QshFzxKdHce+biFX8oft+tCRX/ekdhIxJCBzEmJHJ7eo65niZsV0ez2TOrZT+Nz5ZtyDY7JMMbl5Uavexx75wc2k/tjnj450zItNJj3wBUiETSuMnBZuzSMbZ7h3Ad8aeaHW3+vc+jnTpSzcQyChwrW8Cf4QMW/NxIXez/44FLi+KIf2XTEv1556NzadcGn02HR0PrrCK9Mdf3kRyagHQ/gNu6poqFrrsgQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:47 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:47 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 22/27] hw/gpio/pca9552.c: rename PCA9552_LED_ prefix constants
 to PCA95XX_LED_
Date: Tue,  8 Dec 2026 17:00:19 +0000
Message-ID: <20261208170322.2021845-23-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0022.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::32) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: a8dddefe-8761-43a2-a698-08df554d5cbb
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261009223027099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|6133799003|41080700001;
X-Microsoft-Antispam-Message-Info: NIhMIR4GIL8VYe99SjNTs1tUoHJubShkafpk+4V7GxXDRsQRROVp2cOvBxcXAZM5ehHaUq2XbvXU7GK/HBsfJdVRgh+sIfCL6LtiYQRn7rLE7ZjbsCZJ2uk/iWLbXNNoB83PNz3Id3xQYKaP+Z96++DnCC/ez+4gFuDmSKZqwrfYIe8cF23H8QVv/clgiSr7oxifYNSRmvqRRhj/J54m/201b+1T3mVjm8Lf+iBXGcdQQYecraQT0eTdDlKYPmpWZvdyAPW0DTe2hxC1qHgxGheZVakwXb9Cah/GJZjVwr6w+cDRF1ggxTI7o2hJGLnKMmHxc0R4nP2oY8Ad7yBSTEO7WKPnmQN2NxMqfNs6xBb7ZoolaeDmfTizvXdbNwhLssqiS7Xw9wkRelShH43ExN5zJZoj3qEw63179/OSjYzyaVVtVTFWe9pm8uuwmvFc0e7rVYYY+VlC8+7sNPW6wSyV/GJHk+IqOEom33FR4szqIRpWH6qOykkZjwQBX/8jLUo0CTsd3JrooA1A26DUDERKXLnFaCiB4CgXoY+jdOKaq0rls7xEwhRgSQKylyBxQT9IGhf5O1pjIslO7vOcf/2fp95PKGzDeqzJlG2IOdd784xvHYv1Mt14FBcXpcTfTviUginRPCnCNsHJG9Q8wEcRcIUg9RHfMGRcbzaXAbCb4alVnr38gxnk6I2UKHq/2+0NUaOmSLWjO7wHpuUX0zGoBE6zX5Y+C0nXEH5ExDI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(6133799003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Dsqr3VRhgLHnkt3HudFiqoejSE6r/ilH2wahIBtcCVbVu7LvCg3PKdShpVFV?=
 =?us-ascii?Q?ClVxQm45un71SGJ/hsNnK1h+8VFOVx2xoTzLWSrUutVLVF5rC9vE6OlzChYh?=
 =?us-ascii?Q?7P5/utwGhbdueMCEDMl59OAIWg2KFnRq6/UKRZsJbR5gUxyRdbDC+iq/sJVf?=
 =?us-ascii?Q?8MZMHtdFqufwL6Xlej1v5nrt8JOi5BWAZjJED9M1nzNPADKfTFqveyFNSry7?=
 =?us-ascii?Q?o2yMMfsiidxK832hSy82zksYPBIgh7+5FFtozgO59Ko8uSgzju24xsrzKCbQ?=
 =?us-ascii?Q?Lxio0ye5fHMUUveG+tW2tWBdy2z+WoWbYPlOLeS9GLFSlD0+PwQSB6LbOAA/?=
 =?us-ascii?Q?iPGD1XxXUYkTiLMRl+DwHG8DNnf4maC3l8+KIG03mInmbl2AfKPQHlZVxDAm?=
 =?us-ascii?Q?2hWO7b7Vc7WLwMrrZbGSaNmHXaV4ZSWSwRq99CTaJpewZy7UFdqLfWekqjWI?=
 =?us-ascii?Q?VHVWAuL9r/LyMVe1vH8lhsM3Tom3TI+tzzysoGLrPDyuMBlYV3LCYB5Yq7Hx?=
 =?us-ascii?Q?Ia9ucZUdw2ak3atOAremPdwmLlcIlSMjkp7Z+RMEWqJfJOsFiXceaBPi9p4J?=
 =?us-ascii?Q?tjEZ+TBLcdaUK4u3FwBvVtvKQnGG2q63dcdbAnzGFnHcfmdvi8Tq8AId+u1l?=
 =?us-ascii?Q?Sv/Vg20uKKoFj3dpNZ7vQiINqmM0bG/HEYB5Er6RHGr85VIeyQnJ7cj5LDiO?=
 =?us-ascii?Q?gUdswAhThJwJVxuwCetZouc9cDsbgg4AM308/Fi688dU2CIBAFJSRhaYTvlH?=
 =?us-ascii?Q?aGgNWZowcQGTiNU9uiUrOqlE9G3vb2YYthmQf23vM1gKwk9qRIsPcCe3w9W2?=
 =?us-ascii?Q?noJJbgDZa0qr1E2Mdi1l3TLllztX5Co3PNGS73wga/+yDLOu4dvFfWqLufYy?=
 =?us-ascii?Q?lCueelYfP885iSkjH2zZFQyA05+S8jBurPU971ehSqJeHWjoq4o908Q4Bqum?=
 =?us-ascii?Q?mOSEaIAO8Nf39YS34txJyE4O0cNNozwUjhJHd3NAFrzqnQUkpkHqKMYv5D20?=
 =?us-ascii?Q?if+EOjk4Wddz/i9ToO+6CH9NOcJvl0bIS/8MliGjO9d67R62JpofuhlIgivP?=
 =?us-ascii?Q?b2EYBdQkEDwP9aRQIL/XRZNE/zN200TrxY92XOP65vNrh5hQzq1eoYdqL5j0?=
 =?us-ascii?Q?lsPYSXLQI6A4zwjEU9ciSJxTso3Gv5B4px8VNLCz7kSzTIPlmD8aCzvAbMPm?=
 =?us-ascii?Q?Y7WZ/ngxFcwF0ihgqQ6qH0mtSU+5RvMSoUi7tFInu9Pwc8qY2Og0JyNK2D/C?=
 =?us-ascii?Q?EVZgmJj12lQDJLCO3OHJIKzZC+0hB1T1hRl5pW+9IFAnmHk99cY23NCKuMU5?=
 =?us-ascii?Q?5ql8XGIgCsxDXsEfRpffK4yYvNJhE+qEfZbHpPZqZdCzvKZsc/TfGZk3LEWT?=
 =?us-ascii?Q?JI/JlferrWTo8BYr5/B8SnZpJPYPsuGZ8toCJ58dfx5fCqrkGVFpSi6Ss8Eo?=
 =?us-ascii?Q?HK3l8v3fFPs30UiOSeyjE2/c1EzMLHOuCDAo8BuwzkXTY1Lt4zkDUuH+Ylqn?=
 =?us-ascii?Q?fwY7mAChPpl4e7ccIKpcoM3TEnSYraR1dMk+Dc7k2saBzGucwcb7AUXPxm+T?=
 =?us-ascii?Q?T8gyU7CnT8iCmeuz8y6rQFXHsGYV/yc/lpG7OSH4asl5gMgJCc57z+93fVV7?=
 =?us-ascii?Q?wwKnGAbmsdCuKQx3en5pV1F85TlvWPOKcLQKOmsKWJRSzaItSUmY9kmuTF+Q?=
 =?us-ascii?Q?a741gsbBtZbOUO95mjpFiHpp1adAUnS8Glmf9INjEVzRa4l8ziT8SEcL3rFB?=
 =?us-ascii?Q?YBkZQVcfUnK9PDdvKpJsUiv4A5FoMpI=3D?=
X-Exchange-RoutingPolicyChecked: EElikdJ0rOOTbZKTKA+XT+rPjb7g6YTW2JXHL/kxaAlUw38EkPAzAZJLQlQW/QmQu5WKiuBSI8O00sn/1vu8NOBNs5ROZkuXgN4hj2MAsnZc6jUSeVHX72uIjOwwTAPBP5dvmXoFUyTyUoVAnXbwsulAIVQt9QlvZLbvD1KcJui1TTlYHolWg1igdJA+LhFgYzL8yQpGIq9z0esn0kq94QpBbUr8/pMq4d1rblB+4H5T/sBSHAkSB7AnshOVnvklBJUn0ZoQAgMKdxJBOwcOTl3hZ2MDJIThzUwzOKNBYzhCDxh66iFx9jNmyfCyNkPDl36u/5m8Z+Ntb2hXPDpYLg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8dddefe-8761-43a2-a698-08df554d5cbb
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:46.7299 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mYRr7Q7DQ3nJV9KQ8SpaVvOVURyLRqabKW8piwxj2zNcH/XI5Tdzj9JdBqY9e3JpEleBz/z9rcRVJSufCO++Va+/oGSnx1vbaDGOYjty+Fo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX7+tVC5bvYtgr
 hgC8vJIqPwH8Vj1X35fGHcsdLwmYEttdk6UY4Wp7ekUN4+PWVurHWPsbCvWRrWuY5kmQKh3yneB
 XqKYQfXOfNWp21+1xmMW0Z16UALX20o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX8gdDNBELuzKy
 o6JRaOxebUvg362e9IgZunz50WF8AojdncBOYZ5lQnGH2lvylacJefcnHO/fUP/02le0WnJaKsp
 oXabViqMqGfYEV1xaelkw7WTfKMEzBp7f2B522sRnQLbPv+gwL5nYjCqKqVp66G/GQKlM1ZeJwB
 JjhE+OqXy5s9N8p0FcjQ3/aHmoTmdzoB9wENHWBP4D/6dlElktkVb3YAgrLdMNd00qIO/5IeUrJ
 LxtF4IyynKDychP+sCDvPIYVfprl4nXCqg3bSM4m97ddN8byWqefdb4HacOOr4VVfQ5A8JRjogW
 J3DJQMuOPK3n4ydm4s0EdI08+VGMN83KCs0sRKdqGE8/Y3Z0X8K1+VKX7WKCZBrfgsX8d3NpGvj
 ZBthjFPrr3TyeHD8GR8xjphLcSU/VTI3Gk0pkLfkNFep2bCCf/R+hn6eL22NzRNgI7o5eIL7LD4
 rKkI/iNCLCUSP+oU93g==
X-Proofpoint-GUID: IE63AN7eWqV7ljvEqzmMPIGQqQLycQnO
X-Proofpoint-ORIG-GUID: IE63AN7eWqV7ljvEqzmMPIGQqQLycQnO
X-Authority-Analysis: v=2.4 cv=XbQcX455 c=1 sm=1 tr=0 ts=6b1838b0 cx=c_pps
 a=EJv/EIs7sVlNY2qgxPh4EQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=LP6a0rfVAHIbssw1pskA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This more accurately reflects that they can be used by other members of the
PCA95XX family.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 378eff1a72..7a0de62734 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -64,10 +64,10 @@ struct PCA95xxClass {
  * Note:  The LED_ON and LED_OFF configuration values for the PCA955X
  *        chips are the reverse of the PCA953X family of chips.
  */
-#define PCA9552_LED_ON   0x0
-#define PCA9552_LED_OFF  0x1
-#define PCA9552_LED_PWM0 0x2
-#define PCA9552_LED_PWM1 0x3
+#define PCA95XX_LED_ON   0x0
+#define PCA95XX_LED_OFF  0x1
+#define PCA95XX_LED_PWM0 0x2
+#define PCA95XX_LED_PWM1 0x3
 #define PCA9552_PIN_LOW  0x0
 #define PCA9552_PIN_HIZ  0x1
 
@@ -170,11 +170,11 @@ static void pca95xx_led_update_pin_input(PCA95xxState *s)
         uint8_t config = pca95xx_led_pin_get_config(s, i);
 
         switch (config) {
-        case PCA9552_LED_ON:
+        case PCA95XX_LED_ON:
             /* Pin is set to 0V to turn on LED */
             s->regs[input_reg] &= ~bit_mask;
             break;
-        case PCA9552_LED_OFF:
+        case PCA95XX_LED_OFF:
             /*
              * Pin is set to Hi-Z to turn off LED and
              * pullup sets it to a logical 1 unless
@@ -186,8 +186,8 @@ static void pca95xx_led_update_pin_input(PCA95xxState *s)
                 s->regs[input_reg] |=  bit_mask;
             }
             break;
-        case PCA9552_LED_PWM0:
-        case PCA9552_LED_PWM1:
+        case PCA95XX_LED_PWM0:
+        case PCA95XX_LED_PWM1:
             /* TODO */
         default:
             break;
-- 
2.43.0


