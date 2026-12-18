Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9CE606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=qEWDNzYy;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=mXL4ItxK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebeK-0006fA-UM; Fri, 18 Dec 2026 12:21:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebe4-0006Uz-9z; Fri, 18 Dec 2026 12:21:28 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebe2-0003ez-HG; Fri, 18 Dec 2026 12:21:28 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFtu8w1440488; Fri, 18 Dec 2026 09:21:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=OX5RCz+0p4tbkij4EKtE1rzI5NE6YY5F0U3xe/oJd
 8g=; b=qEWDNzYy64b4OtmuoRK7JYa6Pv4O6egtV5bSilg7E9dXSu3Bz9JuCndP2
 44QdTw9Mo8ByxW9QYBVJdlh0iqNMtbYNJzBex6ZKtcPvkIkWN1u62WXzDevCHYRb
 yCITOLyUoRztwI+CeWJX7TwUf2O5MYD/togG/dL7RDo2lfb73y7UamKaOisdwIsX
 ur/gMiluEzD8dv894GY3uYfJS2PwSPRATWp5P2xgOdCgqjmzNUcvBnjB0fjOOHUQ
 liBpR6W1TGerB6iBCkpcuD0VA1LcOGRNd9DZ9wE1wPx9IqBVbPZMo0pJBUnoVwy9
 y9w8xmhRCVMJaTL9ExCCIh+HYQtYw==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020131.outbound.protection.outlook.com [52.101.56.131])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jn1bfrxtt-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t5BUsLQjMHmmiQXvRht8ndO3CVmydgMfItrMK5pdEjBaFR49IQvuUXvJY/aTKDjsiynbjAw0Dg4r/1RD9Bo4rDPi+wIm7wOy3/2Q3anhERAxZJggZcK85bA1HJ5s9ITrxqy5dY/+WjNsnuf71I2eUxiEFyC3kifznHc4ztQ15LDW5m8xcfT0AsSer6HCaS6CrxQ7fWhvXTitAua5D9cDKOIvvGeYtvT397yhS4VhawOzwcG60GGngOAsTH9aTCLzvrSYs9jVrHrn1l6aOJK27SH2zSlqtIfgUZd32CV/tcUTkQ1COKTsD7pWIZWJy8J6MqAjbE5+aOEdzUctagHB7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OX5RCz+0p4tbkij4EKtE1rzI5NE6YY5F0U3xe/oJd8g=;
 b=Tin3oplHamBKwT2JGY/hSThe24dZGOCmmDyY0xV380eutw8wcC41WIGbFfxUmWlgUOBs+TgoIRnHvstRRlBVdf1zjw/kwPliEKrvx+aF1Cc55Mh+rd1PQjcnWQoCN8FsVNFHqKNIej3/NSZdJZqrRp0sZIaduDS6Z0OvS3WMqaSrxw/PcHbwInAuFJfBLoUuGhBVtKsC80jjwGwCgdSsz5AmZIfA3BwF/SNUDALoc0tuQ6YGCcHpiThw4nWqjeCaDiVe1w6nNmnUtx7urJQxvRZNE2VpyxBxcJOEoy5jxjPzWzkUXcQswci9lZ0Xn27mlIr3XQpOJswdPG0dOSnowQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OX5RCz+0p4tbkij4EKtE1rzI5NE6YY5F0U3xe/oJd8g=;
 b=mXL4ItxKf1bA9liAtn8wnnIr9XCnZWZJyjavmJtiYwMq8I0H39Lk3RnOwaj+ntbIUFIuM7kTP1lkHB7gEw02VYooevQNxWolm3S/nxUw5U3+5JD8+fZUxx19aHKHqJCbdY40y844oTS/EzjrMcEtCOfdX3EVRuxGC+k/xHNBfzw7dpkk585xw9ihRSM4K1SAyF8wvp5QCVqf0x1Ly4+vAtcyXOpfXohJKoV5z+6495o4moGOqEJ6VVHatYRVZ3epq4bMoeDBoHqU5RLuZuxDFabn7oi3ZH1Fpds3/DXoO4r/jnETDWJfaAfNy2GKSqPeP/BtiO6UHkbYSzuxkhEH6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:21:06 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:06 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 10/29] hw/gpio/pca9552.c: split pca955x_initfn() into gpio
 and led implementations
Date: Fri, 18 Dec 2026 17:18:35 +0000
Message-ID: <20261218172024.793692-11-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0499.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:3da::6) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: a3afd677-1920-45f2-41c0-08df5d2b4ca0
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|6133799003|921020|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: awTC5S05DGgFhWh17PmtMIWdo76GZS4I4nlE/B9R7g8J8bl4gGZJnckyGWnEhDSfRfPV81Bg+EhGhsE5WckLbG90QLzCe+xOQHYWPAQojuY73hhabtXqV5VWYufZ/+uZ54+eCkgOUR6ACB+tDjIPawSgWoYtj/FQhdAHXUaWc/vHUPu1xetMo7GXJFg5g+nZU3nXCeMpBRtjdILkz55Cbtsipdf07OgLtkM00i5lIUv8VXbgprGMmyN2NvKzsSBEpvsp1JZsIxKw04cVM8j33ecFdwn9yHp6oRjx64lLYV4Pzg9GPvc0FpAKyHTgy11GTmOcMQXgw3X28Li/DJDuK49mxH+/lboy760Fjm/OKPQ7D9L+UkixjWekpODGMiPDqJTCmFCDZ0kT35fAJvO9H43a63oDVyQEMLvHUAGQXKJD405QHODSgtPeJ3JaCiquyHfP5WzhJKgPr+lIEW0HZ+htmOph+/nffL9lDUb6UKOH9u+RLWP/r8rqOyHeJQTKHQNIE1C03oineiymgqWmb3zn1bp64hEMwZ0pRmQEsCcv1frfZUcsLruNlveHjeAGtYb+tKlEmufpcyneWmPHWvRNus1g6IzZalbr7/jJcI2LRv9liYRfwfN/5At+QGUabYBLodsJj85lUQ8eZcmUcT3sFe0LzTK6tnL8RvmRYq8BnJ+LdB603SSFXlJ1UkNslizk/hHmXeXxnXtyVc/yFran4KKJ6K2LesTMMeP5RQ6F8TkWRLDYkvqp3qtBfeKa
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(6133799003)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Bo7euLRkXt9LIeWcAy4XFsM+ze71mUGM/CEnb/wL2d/p14X0uhIpUuL2oHMf?=
 =?us-ascii?Q?cT7vDwrQUYlPzBKD2rkzxWBz5OizA87x83pOsnv3/z1djPeqIpS6oYhNfvbB?=
 =?us-ascii?Q?sMwi7vU+E+lnQ0rayCLVFIDC3VyvWNWYOiebj0VLMIe9AjILMzZGC1+QSwWX?=
 =?us-ascii?Q?WbXUvpFb/cAUiVb0rE6ArSAbdTzx1oCvw+kH0SbyrR/TWPdbbbYjTblKzmEQ?=
 =?us-ascii?Q?fpF2SqWh5B7xYhJomJ//N7c6ZxrC5fff+rj0FTcUUtMMV3sTMANRS756bYhT?=
 =?us-ascii?Q?j8HN1p1VHhozHGFW35sZVA7inF2DbHb3k4xszMN4VIhytOQPrhOYJN/ioEB7?=
 =?us-ascii?Q?bz33HDdZRQVCGfinhrYjF7yCyJJymgNbwVRs9CTN7I7NEdJcZSSHS0vT2612?=
 =?us-ascii?Q?sjuMoR+UJS9/Qw6q1jk91ZChORL2g8LovYgeMl1B8Xd4/8imskQZCj8aTeqP?=
 =?us-ascii?Q?jJhSsqr3C+qucqtve1d8cXp9gXTshGklF/Da730SoWuMmBZ0cNVrAoHBAKjY?=
 =?us-ascii?Q?PMcRmIL8wZWbV7jjZi1FgvfGZT5IExHcooo73iQkxs72yUH19NlNRRLLUpmz?=
 =?us-ascii?Q?wAOAjZwdoeYhDjl3rH4Go2HidVMLWrFVog25QtNpscC+/M6LWpjzigMeVwNf?=
 =?us-ascii?Q?R9YqbS9GH5OXJrHEQRVOM+MVVpMKUtMskA5d6uRhLHraKt7dX10O+lA9QvPP?=
 =?us-ascii?Q?pTM14xfJSenNYdHUM8xyYVnC9K2dC3jKdjHRewmSgqjTv+mKXKSjHhhcUGxL?=
 =?us-ascii?Q?j9hUTwMafWDHQJgDx4vpOWrr6vfL6df544w/D40kSybFRiJHvvjVINiErq25?=
 =?us-ascii?Q?rGK6vFEeW092rJ6SD40vlgEH9Rm/GqEW/uuZ9hvXSzB6Njh+hk5jvXdNMhwj?=
 =?us-ascii?Q?VL4PfxtCyJ0bzEDxHDFADF9cG/48jiI3MSY3aWMnp82DEZiNanlFtcQ/I9bz?=
 =?us-ascii?Q?9dGgdEWiOQYFOtPJTJOPBGY5AHm8A7m94uPKEWyy7vNXa1IQs4SZZ6QF8khA?=
 =?us-ascii?Q?mdqXckO0cfo5XdOJT2KtRfKqzYmb3Fd+qcx1X4x9zAtAYS0+UuHr5KgYp6NS?=
 =?us-ascii?Q?vfcv23PRlz0j2ACUqCVqlSCHRZLg+fkJFqBDPxup4TeqW73ItC54MSOGZ0DR?=
 =?us-ascii?Q?V2l7V6BjLT0I4dYjzAg8zq+4lBoFj0QTXL45ZjY10X2RSLsgcsLmwNBLyJ+n?=
 =?us-ascii?Q?4eiIMs460+tTmttvuW3QZ90vpMSjre+W67m2+jYK/cTpr7s9Y2zKucMq/X7V?=
 =?us-ascii?Q?IBWePwfqzVVVvchFtzElbnuYDX0PPc/ErVpiaciUv9SHnF9xqSWxJtpkiGy/?=
 =?us-ascii?Q?94It0+BTS7nAmRDQq6lFpuD8iRDXHacSOQRf9trgH3lWjuSwr+Yow659pM8u?=
 =?us-ascii?Q?fo7l5tu+F0JXdB3sYFMwc6JSY2RzcN6CS8L1IEntiXbw2aWE05sCvh9tvVu+?=
 =?us-ascii?Q?jM35syisJli9yN1uqCNNDK2du+xHVvEkzO/ch54awFjTZe8zfoUrPZD0wDRL?=
 =?us-ascii?Q?52J9Iz/LpDBSYN9mfbM1IEDuPGlTzKRwyBhSTXWo2QS/+h0nGDOwLXReqlJZ?=
 =?us-ascii?Q?IPe+c3pAzsord45iYSUKlZHB43N2qgu7SRSMOWfH4A20sd+gitP8E42TWJlw?=
 =?us-ascii?Q?xaa2U5MxtUxcHdA9gguowvsQHa1p/HjK0mC3BKn3lIoVCtPE67k8ptlaAOJN?=
 =?us-ascii?Q?ouUMO45WFxY6jDyE97qzceAlIF5OTrk2j8smSzTMZoLn+2gw8c1eecj9Cjcg?=
 =?us-ascii?Q?1Bc+f/ZmFJsBli9rlzSf5/BscBph0mg=3D?=
X-Exchange-RoutingPolicyChecked: k4YXg073KjQJL1g1sIgMLbGTGVCuSg//W0oNtkMMgj3GLAAS9Onh+Gxg6YaOooSvXvnL43XVswirHfucyjC57HCuFDD5LJGxsMxbiubY/NnFFoURm2nBnB/LdWcDATgrEg3oQyHVBMoAKG42OzkF5MFUGJH2mubvt/l5mP3vBLw8ziWpAWe74ZkCTFm+t61X0LnAsPCrjIcARay8njm0RpaaNFwrunnKE//6sLaOuPZxqox8zZAGwG3pfq9J/iY5aXHuJK1SBCrdEOr1MrUw3a6efpP1ztYFHv6f4d8p9WEMwVhBmCBubyDNtJtHZ8oqt2g2LK757bl6rzDJv39gHw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3afd677-1920-45f2-41c0-08df5d2b4ca0
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:06.3983 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W1xqpct470+debH5+tGr8QHmmDL5hvsrZ/GGOQIyFIqcmtdYFRBZuqA4ZztOifR4fDCWy8eza10GneYGm7nFd4tRqN+qvEjEQgUkQxOkgJA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX2p84eIIt/59f
 oazB/QZ0y4oBRFvytFKZ6ncqTF6zF+2p6ess/PhBarnB2EerXFr2Mrok07iEwtwtucvHhCoi1sJ
 hm1paZkfF4VRdNYQdDqxbIo4FtT8qdHd4ARvsXa9FkdKx/uH+5FMNBgli1HXvZenScfe51VVoin
 xsy4/YidrR+ItCDFbHu7p6U3fzQhjyPWobce1FY0DwoF8WRgTgIEQQRs03hwBTr8sTpUltnYoCB
 g1WhoKtCW5C1HowmSjqbBwUR8l+iXAyOi68iCgMLrnsDKBrm6NLyBuN9L89VI1kYErMn0lqUHAt
 xFdGJ3OJt7Mn3sMuX1khBSHV8HQozx/3yJRZXqqYJp2GwsVTKL0f9fYHi9v/vPufecHYDvPXtb5
 V7FpdVnqTSKr/j0Hai6AfNiKMzFP0Ak41GLTqE0cww4HatsGxukVngtZY/oV9sg1un5phOCSpry
 mnQL5nyFJqp3zOiKKGw==
X-Proofpoint-GUID: n7x7B5OT16wR-EcsZzfH0kG_xBMNeME7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXzZ+CGnB2K3sO
 ltEHqzoEd9sO+5hQx7tEISVsIBJqdYFLc4/N3psk69wYxblmSb1Do4w7CIzDblKUW1r9EAL6GzI
 EMA1MDgR/ZS08LmJQZQhIY0/EEnyOSY=
X-Authority-Analysis: v=2.4 cv=PugG/AM3 c=1 sm=1 tr=0 ts=6b256b83 cx=c_pps
 a=xmbubLo1gGd65bmaoQID5g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=acGggoeSWQWOOk3M5ZgA:9
X-Proofpoint-ORIG-GUID: n7x7B5OT16wR-EcsZzfH0kG_xBMNeME7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 37 ++++++++++++++++++++++++-------------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index e147385a69..de699630bf 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -609,7 +609,7 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
     s->len = 0;
 }
 
-static void pca955x_initfn(Object *obj)
+static void pca95xx_led_init(Object *obj)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
 
@@ -617,17 +617,26 @@ static void pca955x_initfn(Object *obj)
     for (int ix = 0; ix < k->pin_count; ix++) {
         char *name;
 
-        if (k->has_led_support) {
-            /* LED variant: expose the LED selector state as led%d. */
-            name = g_strdup_printf("led%d", ix);
-            object_property_add(obj, name, "str", &str_type_info,
-                                pca955x_get_led, pca955x_set_led, NULL, NULL);
-        } else {
-            /* GPIO variant: expose the pin logic level as pin%d. */
-            name = g_strdup_printf("pin%d", ix);
-            object_property_add(obj, name, "str", &str_type_info,
-                                pca955x_get_pin, pca955x_set_pin, NULL, NULL);
-        }
+        /* LED variant: expose the LED selector state as led%d. */
+        name = g_strdup_printf("led%d", ix);
+        object_property_add(obj, name, "str", &str_type_info,
+                            pca955x_get_led, pca955x_set_led, NULL, NULL);
+        g_free(name);
+    }
+}
+
+static void pca95xx_gpio_init(Object *obj)
+{
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+
+    assert(k->pin_count <= PCA95XX_PIN_COUNT_MAX);
+    for (int ix = 0; ix < k->pin_count; ix++) {
+        char *name;
+
+        /* GPIO variant: expose the pin logic level as pin%d. */
+        name = g_strdup_printf("pin%d", ix);
+        object_property_add(obj, name, "str", &str_type_info,
+                            pca955x_get_pin, pca955x_set_pin, NULL, NULL);
         g_free(name);
     }
 }
@@ -720,7 +729,6 @@ static const TypeInfo pca95xx_types[] = {
     {
         .name          = TYPE_PCA95XX,
         .parent        = TYPE_I2C_SLAVE,
-        .instance_init = pca955x_initfn,
         .instance_size = sizeof(PCA95xxState),
         .class_init    = pca955x_class_init,
         .class_size    = sizeof(PCA95xxClass),
@@ -729,16 +737,19 @@ static const TypeInfo pca95xx_types[] = {
     {
         .name          = TYPE_PCA9552,
         .parent        = TYPE_PCA95XX,
+        .instance_init = pca95xx_led_init,
         .class_init    = pca9552_class_init,
     },
     {
         .name          = TYPE_PCA9535,
         .parent        = TYPE_PCA95XX,
+        .instance_init = pca95xx_gpio_init,
         .class_init    = pca95x5_class_init,
     },
     {
         .name          = TYPE_PCA9555,
         .parent        = TYPE_PCA95XX,
+        .instance_init = pca95xx_gpio_init,
         .class_init    = pca95x5_class_init,
     }
 };
-- 
2.43.0


