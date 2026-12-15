Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C19606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=VbhXjboe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdMzp-0000Mt-Hp; Tue, 15 Dec 2026 02:30:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xdMza-0000MA-Ew; Tue, 15 Dec 2026 02:30:35 -0500
Received: from mail-eastusazlp17011000f.outbound.protection.outlook.com
 ([2a01:111:f403:c100::f] helo=BL2PR02CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xdMzY-000714-50; Tue, 15 Dec 2026 02:30:34 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JHVOcx1Ys45dlXHOAYyKtBjBW5BiNNRXLlS68aSAAISbVSeByuL5Jszm58qKOkVbNE/VnFmK71NJHniVPFdL9TLRBALTx5NuYXnLdKEWd2V/BPPsoRbI1h0SN6R/DLb/LVKtmeP9b1qo+Mitt2ag+WhyeTKDpBJQsa6uaWJEU0Jn3adPdnv+kB9qzgu2MH7ps9jW1ky8OE7uLCQcshZD28qw1qkaYFQjGA4L3KXsGbWk95MzNxndKeEClKwdtLeBzMEq70D0BPNIdqELD1ZfT4JXhd6CFOKliYg811g8pkvYHlVvhqLHiYptuYaiQREsnNzcMD77L4qErkGtvXNnbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ro3Q1LMf1d+OgV/KsFlERa1O2cicmzOI8YsXznGvM1E=;
 b=v+V4MC2H30UDs+pfm0Im3tomIX6GRSOG188SdOb5Z1QXcXVDRqvHbgyObG0MArBErFLsUPkS2wqFVjp6zx58+rUTMRZurMOdEj3QZ3TQwKCIhDlkKFiMhvIW8RfS9M89N4mYAmEo5QgBFjcVWakMSMKIhjEgi/lVJE0oqF6hLZChIyinzeiHu/WX8tDIw7zcflaQ53fWKgra75+pcQ+lljZKpgnFEkdSE9pVwEJsMY4cNma86yuMTPHzTRFYzQAi7fDe2esoGWOnE2lsyB9HpZzKr3J4vj09UeECFlU5xPSimTy2i78wQ7f4qaUdmIn5o9WhPxAXR8+dMYdaI4Gu+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axiado.com; dmarc=pass action=none header.from=axiado.com;
 dkim=pass header.d=axiado.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ro3Q1LMf1d+OgV/KsFlERa1O2cicmzOI8YsXznGvM1E=;
 b=VbhXjboe0e5YVb+83EkCRuFla8tvmZBgUvImOEI38HWSEjJk23I93df1Ybbd47apEerHddm8+PChcmePYQKzxEeTNiz12hyY8oSzNf9UKnNhNhkaAUbOf/pRnsEd/qhPsdp9Whp6po21246VcYFMiWmrq9gXqph2lWvhmHSlOahJdrhp7q7IdtQmpcE+mqkE5NF3gKbhb0p9xz7Bbd5Md2k7S6IE1G6kFXITm5sh/WYPFDg6Vi8m+WbAMgJ1buVtZxQliPP4qkrI2Pt3UmRyxe7/K+lsCjrX+Oh74qefgyqbR1fgAMPgoTSSqFMj5b8iTpDvKfybO2xbCpTtB56H7A==
Received: from BY3PR18MB4610.namprd18.prod.outlook.com (2603:10b6:a03:3c1::12)
 by PH9PR18MB126387.namprd18.prod.outlook.com (2603:10b6:510:3ec::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 07:30:25 +0000
Received: from BY3PR18MB4610.namprd18.prod.outlook.com
 ([fe80::3a16:7cd7:36bf:fc1c]) by BY3PR18MB4610.namprd18.prod.outlook.com
 ([fe80::3a16:7cd7:36bf:fc1c%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 07:30:25 +0000
From: Ratan Lal Dondi <rdondi@axiado.com>
To: "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "jasowangio@gmail.com" <jasowangio@gmail.com>
CC: "pbonzini@redhat.com" <pbonzini@redhat.com>, Kuan-Jui Chiu
 <kchiu@axiado.com>, "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, Ratan Lal Dondi
 <rdondi@axiado.com>
Subject: RE: [PATCH v2 0/2] hw/net: Add Axiado HCP network model for SOC
Thread-Topic: [PATCH v2 0/2] hw/net: Add Axiado HCP network model for SOC
Thread-Index: AQHdd2TPo+h50obnq0SYTgVF+HHpMLdd3K7g
Date: Tue, 15 Dec 2026 07:30:25 +0000
Message-ID: <BY3PR18MB461002AF05C1E42E741C0AF3B55F2@BY3PR18MB4610.namprd18.prod.outlook.com>
References: <20261118135631.3563037-1-rdondi@axiado.com>
In-Reply-To: <20261118135631.3563037-1-rdondi@axiado.com>
Accept-Language: en-IN, en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY3PR18MB4610:EE_|PH9PR18MB126387:EE_
x-ms-office365-filtering-correlation-id: b8a0a9d7-f79c-4af4-8e2b-08df5a7d4959
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|38070700021|261022075727099003|10067099003|261021130227099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261022115727099003|261022113327099003|261009223027099003|261102123227099003|261028144727099003|56012099006|3023799007;
x-microsoft-antispam-message-info: baAHYabezQ+KMDuMj1Io0zt2TMevs7d/FJIxkt7XfVsEWNa/LRfLe6RP9HX4626rYu/sg3isRLjtK3ipl7Egi9AidShcADBNn5tGbADwLnaUzenlWp88BnAIpaVeUq6dkYL5QFx2/lkuiAn0VxedT/nBOLAK3Gzg0zsYCYgNCDn4GLRtqfhF/XreRBK7crnqWCUmg5KlCZR7tRBXeQOc830olecLW1bkOhBwA9EbEFwTStdUyeqIw/QetFUOchFWKaLQyoR7VFaYij475f8iV1Kmg1l4nnTyBBXHo0RRq0kTrD7T0zD79dxiXpHN59AEDNGtZsaOs33WfOlbwir57IOHA12m7cTS+io9OoP4k4XLJHls0NDkyx9Pgaqb93g8J4Zs7CHOVEg1e3+72clB/6UgX9D8j7q02xd+TFLfYsC8ogmRQcRGVNQpuX70SynF0sei07Dlkl8Ln04iKq1hR8hE0/Mm4dXJ2fPi2w3mgnNGg+s7zjwGByGcg/YNyLybEEUS2jRR63XttLeZLDsBegySZntlJc/n9Dia2zQ9gn2OA1B128w8LL+bOd5kvug3V4WU6rpkPOnVZnJLmUsuy24pn0VkfIs4HNZWcVbKAjm+7fUJcw/wFalK25VNgDbQOirGC5FBFeEooxBhvLo5xmnfgXC6NlsnejdVqwfg/Co=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY3PR18MB4610.namprd18.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(261022075727099003)(10067099003)(261021130227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022115727099003)(261022113327099003)(261009223027099003)(261102123227099003)(261028144727099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?uRS2TJvN1AQl9D+GKMAmqSZS5fsxzsK1U6MvBL7ioreCTYV2mBdDdc1xuLuF?=
 =?us-ascii?Q?pZIbaCprnhLU8nDXwvVSw4yY2o5NRSIMxVYUYYJx4RdFT6A7kaN/rT/wLwI7?=
 =?us-ascii?Q?4THBl9XKJRJ6fKQb6abhnLRMwwYQvwkTwDHusonBYI1QZmNTQqKGtIUqFAi3?=
 =?us-ascii?Q?sLVWggMZ5kx1NRxRCqEwIAn/zQee5jfdKK+uD54JbdCBdH7yB9a7CxYstJNy?=
 =?us-ascii?Q?Q626eCS8Tku4owLD48baeG6L4YQ8ENmErgBieU7FG179Z+zZHUybRctaoiLn?=
 =?us-ascii?Q?Q7SeF9L7lE7avBNwKfVSqM1HyF8+Pzq1Uc/i7w4y22TxafX7EAIpzHzM3/bZ?=
 =?us-ascii?Q?pQZcFfTMEE0GdPOg17Ab+owQ9B/vG0oVeeMlFXt8ZZxQy0nR1KUjBac5JQDv?=
 =?us-ascii?Q?GFoiXzGD3Zn86NHkPaXc1xFeQBadpol9EGObRD1bkfSTndSEVG0tea/PTrbb?=
 =?us-ascii?Q?Zy+IErhogqTX0Xs6m/8nrzxf1QqdCX8rZPkokvri0ZXGc9QIvHhs5Fo6NOJD?=
 =?us-ascii?Q?S63TXrwEcY1XFxX3Ok6HgzAQ8yaPonlze1fx/NFQHBsCF/9ORX/KGK4QCH8x?=
 =?us-ascii?Q?LUrHLimhUdRqRYQznTq6SV5iRmrxUrD3+g8mswmjH8NTsVA2/r7W/8ihncTg?=
 =?us-ascii?Q?WC6QC0dGMrOpFDZQqcnI4WjGCJSCg5DWkoY/zSR5HQtUh87QAmuRfFq2o14V?=
 =?us-ascii?Q?1hqBgGYMlYS7UvGGkHR5EJnu3Ro5FsOX4Z7zflTVom7KidLPxxTKrR9U/ANQ?=
 =?us-ascii?Q?pr7pQwTKbtyDbw9EDzmaFLjEtf8D0EfnaMvLfu1pfKCDDZUX32WnabiQtjwQ?=
 =?us-ascii?Q?pqmVR2+kICLpnRwn6jd7795OkG5NlmY6kbpl1R6u7DPPq2bqtqcfPNvC65/w?=
 =?us-ascii?Q?zw7au7FChaKwiBXloCbFJATJ7k57tD4FgUwJ9pa/heIngo3y5rsxhMxmgPPc?=
 =?us-ascii?Q?M3AbnOtx4sWc+mi2rwdAQF49wR8stQqCoBIZVDQhldvzng3kVskovM7GWvJD?=
 =?us-ascii?Q?VzCUTJ4nCdr/nyUxkp/VzD1OVYBMjuNezaU0l5TQQBFOEVk83fA9oobGSDPx?=
 =?us-ascii?Q?oaQzq2iiQGq6uKToXIrI/eiacmQ5OMk6plCJWl3h+5Iu+PezNCiI9ph19tl2?=
 =?us-ascii?Q?YriaEDFbpkfNrW3UPMgletq0dBFZMBYqDC1cEt7NC4j9bjLcjoFHBzrW98kQ?=
 =?us-ascii?Q?tHILWkUbij5aVBFUuJjNmvQnlXWS1pZewo426RW57ivg6KLQrEyqEVNYgyMp?=
 =?us-ascii?Q?0apGZjp9daa5hE2NV5buZE5WwuvVymKQ8OfJkt/h+oUlYzTKTmZgf3GuclCj?=
 =?us-ascii?Q?Yw4ZE81iAfhLaeF+WcNQbgEAfpcd8ZNOOzp1QdBpjHJfjVDc3a30oaF0Cjkw?=
 =?us-ascii?Q?TSf8kTLd9W5c31osQlWfW1MAW0IcaMICMZe/8713Bc6Azffi3+AvFPxx+oAv?=
 =?us-ascii?Q?LYVpyH1JkEbGY1tjOTSYUiGUF0Mj2QHiQlyGsAHqdr4m7pg+JSodkGY4FKfv?=
 =?us-ascii?Q?UtjEcRvqUjShSAtowQPlsgXsG6hEthnmZZNwWL3mL6q9OZwwbLS6UphC8D9U?=
 =?us-ascii?Q?/OKpbSmLkrStzoDgiKw7lpm1rb515ZIsXqcRcr3kDKr3vsQAkc6atQn7fI64?=
 =?us-ascii?Q?21aeh40p/iSfAayGyLKcr7aKt4VVMutKMbmdkooV5AI1hxnKcfreM3LqPaCr?=
 =?us-ascii?Q?Ajy1HPcXzmEQafiNLFw8E5BbGeZV9SEcQxHBiKsKon4decpS?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY3PR18MB4610.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8a0a9d7-f79c-4af4-8e2b-08df5a7d4959
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 07:30:25.7514 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tAZIcFpbpS+ZKbMC3HyZ3HvnbktB2QJmKfZ7JuJbxZWIN8Ts5SL/onV5L9I2nsEszCNOY8XvcKhXUe66GAq6Aw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR18MB126387
Received-SPF: pass client-ip=2a01:111:f403:c100::f;
 envelope-from=rdondi@axiado.com;
 helo=BL2PR02CU003.outbound.protection.outlook.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jason, Peter,
Gentle ping on this v2 series.
Could you please take a look when you have a time?

Thanks,
 Ratan Lal=20

-----Original Message-----
From: Ratan Lal Dondi <rdondi@axiado.com>=20
Sent: 18 November 2026 19:26
To: qemu-devel@nongnu.org; qemu-arm@nongnu.org
Cc: pbonzini@redhat.com; peter.maydell@linaro.org; jasowangio@gmail.com; Ku=
an-Jui Chiu <kchiu@axiado.com>; Ratan Lal Dondi <rdondi@axiado.com>
Subject: [PATCH v2 0/2] hw/net: Add Axiado HCP network model for SOC

This patchset introduces Axiado HCP network model for SoC AX3000

 hw/net: Add Axiado HCP network device model

The HCP (Header and Crypto Processing) block is the substantial part of the=
 series. It is the SoC's network complex, built around an Inside Secure Saf=
eXcel EIP-197 packet engine that acts as bus master for all packet I/O over=
 four command/result descriptor ring pairs. Five MACs are demultiplexed by =
an "application ID" tag carried in the EIP-96 input and output tokens. Only=
 the packet datapath is modelled; the
EIP-197 cryptographic transforms are treated as pass-through, which is what=
 the guest asks for when the block is used as a network interface.

Refer Axiado website for more product information https://axiado.com/produc=
ts/

Testing
-------
 The user-mode network backend is required, so configure with libslirp  ena=
bled (it is auto-detected, and silently absent otherwise):

  ./configure --target-list=3Daarch64-softmmu -Dslirp=3Denabled

  qemu-system-aarch64 \
    -m 4G \
    -machine axiado-scm3003 \
    -device loader,file=3Du-boot.bin,addr=3D0x3C000000,cpu-num=3D0 \
    -nographic \
    -serial null \
    -serial null \
    -serial null \
    -serial mon:stdio \
    -drive if=3Dsd,file=3Dobmc-phosphor-image-evk-axiado-qemu.wic,format=3D=
raw \
    -netdev user,id=3Dnet4,hostfwd=3Dtcp::2222-:22 \
    -global axiado-hcp.netdev4=3Dnet4 \


In the guest, bring the interface up with DHCP:

  udhcpc -i eth0

Then from the host:

  ssh -p 2222 root@127.0.0.1

With the unmodified vendor Linux driver, the guest:

  - probes the HCP and brings eth0 up
  - obtains an address over DHCP from the SLIRP backend
  - resolves ARP and answers ping
  - sustains an SSH session and completes an SCP transfer

Not modelled
------------

  - EIP-197 cryptographic transforms. Descriptors are pass-through.
  - PCS/SerDes behaviour. The guest configures these registers and never
    reads them back, so writes are accepted and discarded; the link is
    always reported up.

Changes since v1:
- Rebased onto current master to resolve merge conflicts in
  ax3000-soc.h.
- Removed an extra blank line in ax3000-soc.c.
- Replaced AX3000_HCP_IRQ_BASE with individual AX3000_HCP_*_IRQ
  definitions in ax3000-soc.h.


Ratan Lal Dondi (2):
  hw/net: Add Axiado HCP network device model
  hw/arm: Wire up the HCP network complex in the AX3000 SoC

 hw/arm/Kconfig              |    1 +
 hw/arm/ax3000-soc.c         |   31 +
 hw/net/Kconfig              |    3 +
 hw/net/axiado_hcp.c         | 1372 +++++++++++++++++++++++++++++++++++
 hw/net/meson.build          |    1 +
 hw/net/trace-events         |    7 +
 include/hw/arm/ax3000-soc.h |   17 +
 include/hw/net/axiado_hcp.h |  172 +++++
 8 files changed, 1604 insertions(+)
 create mode 100644 hw/net/axiado_hcp.c
 create mode 100644 include/hw/net/axiado_hcp.h

--=20
2.34.1


