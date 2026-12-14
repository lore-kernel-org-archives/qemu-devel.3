Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811EE606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5Cs/fp8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdDwl-0002bS-B7; Mon, 14 Dec 2026 16:51:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xdDwj-0002ZZ-SS
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:51:01 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xdDwh-00020g-T0
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:51:01 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so736815e9.3
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 13:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797285058; x=1797889858; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZMNrGA4tOqWHFSEu85iWKjBZjqG+/4cx/HqbihRAQLw=;
 b=d5Cs/fp8Eedg19OQPI5RuL2Xo6oIvKGbLDNf3UeYzcGDQfpSYDucpcE9KuTrglmkNF
 4II7iT0Zlt8u6nXxwx319fhov6zdMXZ+WcQF3tw9hVpL+DMnIRz0AukD9y26VxcKuDit
 kqgudPGt17mvGTNsKxkV0FEPtLbWS/j2YCERJGkOXJXro53OShNqGwDo+Gp0uUk/BfUT
 0kk+2b7/ffCvTJUIrzO9DDXN6Qf1o2s6jspDFvQ8ZaDjHm3vAz4VzVOmopImx+z3tEFH
 aZSrZ67Oo4tgocZT7UZg9fDl+fmsxrcswYPioDjo18kz2NQM3wKvYOogWoy9W0bqA/W1
 wVjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797285058; x=1797889858;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZMNrGA4tOqWHFSEu85iWKjBZjqG+/4cx/HqbihRAQLw=;
 b=T0fOx4MMLkbVA6NK/N4Jz+Wvxo79K4xHQJ5CpVNkeHAyf3PBJqzk6tUaKyjsM/atbF
 InSOoH1ohZEtMhrV4plcPouoAS3wgpi7o9nz7SveyOxQmERsBeb18KACw2c4QoLkKpnE
 NgzuiM4rmQLsp+2BIZH5zHMWmS+OAmh044GnbmY6+srPU/IvLot6N3bCDqFzRtVlMIQu
 3OgcEPcFocW9fd1fnFfmheflS5yiKBF/4y/zM3hRE8yJGjogPQyQYWnAdVJ3TrSWwxaA
 jvUY8JWhNje/e191sxuuy+7jNrkF/zewpWGfYKeL48ofNB8F30SQ2ZXD28BhCLnpqyBf
 yepA==
X-Forwarded-Encrypted: i=1;
 AL+hErFrNCSVDehcw8IfIo/dujaOYuulIIHoTVhftByRBF443u9RAVXmyMZRgFaHBQYyiPlDJD+4pveZ+Ul3@nongnu.org
X-Gm-Message-State: APuU4Z+4PEthwf2bkpTipVIs37CIM03DTdCvWQeuX/StWpx46YOWgJOe
 gXLT7Z/ypcarueLPtTDjP8zu9P4B7nzGRQXaOgE+cQIq90Vp9qrywcgdrR6T/w==
X-Gm-Gg: AZFdTZcxsyJoRuJ8EI76JA+1zSM8G0xlnAvtZtxQdKezZO9DH6+qI1fWFK3AnacDkE+
 iLB9RYC+BZLsoNxPjtXOm9Lz+B+0UCLirNmHyqP5wmlc1hMBcnpe4artT1ORoz90IZvnAUip1oF
 hdX6Ec2ce2ndVMsM9eezBD+tK2zaH2CdoT8PHa/2EsGHxUw1yQB2E/CGOfMQiHGMfnuZilzWT/V
 xKOdH6nzd00ARnFQm/sWfDXAPY/CLvqqOkLSjqmSA3h9c173tg7d3fpZbWsxazTU8lq5lqL+Oxp
 yf7lfVVoyyNrCGNXl57HbeExS/9ww8wLE1L79BBk89u0t4tjljRHXFE8yzCNwk4+EQEzWk1o65v
 gZbhb7IJukYD2N6cU8xJC8Z73HiDYlB9K8fgTXxBCt3KWAPsumVnBVw8jwDu2Du5H/9fapgfDS9
 +bJzlohpClgi3WTNquUreJZ3UxEvm3zjL9Nysk7bwKKa62fChsOpAPP0K1Ha2o4nYwnQ/t6kTxu
 t9lb12vU0mnl7vIhqTXpjV1dCCX37NpnWFZI32jIKIG7H6krs3sxPp8hoyz1PyfGnyNsN33wj8o
 pM8lhdeXZGL3X1yvY8tewzY9tbjyteZb9+lzvGDcSCBaXtoKiqmEkSJFgBSZvJ8y0Pni7GYIODT
 ie/F/p8a+ODQkKYrHRWwMbJWuzcPJKNNWbgOCnOx8wEqj0/SBrQ==
X-Received: by 2002:a05:600c:8b35:b0:49f:ce78:356d with SMTP id
 5b1f17b1804b1-4bd8c4fce50mr97645e9.30.1797285058399; 
 Mon, 14 Dec 2026 13:50:58 -0800 (PST)
Received: from ehlo.thunderbird.net
 (dynamic-2a02-3100-24d2-4700-b589-7a95-5b01-6b4b.310.pool.telefonica.de.
 [2a02:3100:24d2:4700:b589:7a95:5b01:6b4b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcaf37sm2173735e9.11.2026.12.14.13.50.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 13:50:57 -0800 (PST)
Date: Mon, 14 Dec 2026 21:50:55 +0000
From: Bernhard Beschow <shentey@gmail.com>
To: qemu-devel@nongnu.org, Bin Meng <bin.meng@processmission.com>,
 QEMU <qemu-devel@nongnu.org>
CC: Bin Meng <bmeng.cn@gmail.com>,
 =?ISO-8859-1?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-block@nongnu.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v5_07/10=5D_hw/sd=3A_sdhci=3A_Pr?=
 =?US-ASCII?Q?eserve_uSDHC_status_enables_for_U-Boot?=
In-Reply-To: <20261104165927.678833-8-bin.meng@processmission.com>
References: <20261104165927.678833-1-bin.meng@processmission.com>
 <20261104165927.678833-8-bin.meng@processmission.com>
Message-ID: <B13D048B-7623-4FE0-989A-B5B9893FE52A@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=shentey@gmail.com; helo=mail-wm1-x32a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Am 4=2E November 2026 16:59:19 UTC schrieb Bin Meng <bin=2Emeng@processmis=
sion=2Ecom>:
>U-Boot's i=2EMX uSDHC probe calls fsl_esdhc_init(), which resets the
>controller and programs INT_STATUS_EN=2E esdhc_init_common() is then
>called, which issues a second RSTA and only clears the BRR/BWR
>status enables afterward=2E
>
>The generic SDHCI reset clears QEMU's normal and error status-enable
>fields=2E Consequently, the second RSTA removes command-complete,
>transfer-complete, DMA, and error enables=2E Commands still reach the
>card, but QEMU does not latch completion status, so U-Boot times out
>and fails to expose an MMC block device=2E
>
>Preserve the normal and error status-enable fields around RSTA in the
>i=2EMX uSDHC register path=2E Signal enables still follow the generic res=
et
>because U-Boot disables interrupt signaling and polls INT_STATUS=2E
>
>The IMX6ULRM describes RSTA as clearing read-write state and does not
>document INT_STATUS_EN as reset-persistent=2E Treat this as compatibility
>with U-Boot's established two-reset initialization sequence rather than
>as behavior directly specified by the reference manual=2E
>
>Signed-off-by: Bin Meng <bin=2Emeng@processmission=2Ecom>
>
>---
>
>Changes in v5:
>- Adapt RSTA status preservation to the unified uSDHC switch
>
>Changes in v3:
>- Preserve status enables for byte, halfword and word RSTA writes
>- Integrate RSTA handling with the uSDHC clock translation
>
> hw/sd/sdhci=2Ec | 19 ++++++++++++++++++-
> 1 file changed, 18 insertions(+), 1 deletion(-)
>
>diff --git a/hw/sd/sdhci=2Ec b/hw/sd/sdhci=2Ec
>index df921b85e8=2E=2Ef6419319da 100644
>--- a/hw/sd/sdhci=2Ec
>+++ b/hw/sd/sdhci=2Ec
>@@ -1831,6 +1831,7 @@ static void sdhci_bus_class_init(ObjectClass *klass=
, const void *data)
> #define ESDHC_TUNING_CTRL               0xcc
> #define ESDHC_TUNE_CTRL_STATUS          0x68
> #define ESDHC_WTMK_LVL                  0x44
>+#define ESDHC_SYSCTL_RSTA               BIT(24)
>=20
> /* Undocumented register used by guests working around erratum ERR004536=
 */
> #define ESDHC_UNDOCUMENTED_REG27        0x6c
>@@ -2127,9 +2128,25 @@ usdhc_write(void *opaque, hwaddr offset, uint64_t =
val, unsigned size)
>         break;
>     }
>=20
>-    case SDHC_CLKCON:
>+    case SDHC_CLKCON: {
>+        uint16_t norintstsen =3D s->norintstsen;
>+        uint16_t errintstsen =3D s->errintstsen;
>+        bool reset_all =3D (val << ((offset & 3) * 8)) & ESDHC_SYSCTL_RS=
TA;
>+
>         esdhc_write(opaque, offset, val, size);
>+        if (reset_all) {
>+            /*
>+             * U-Boot programs INT_STATUS_EN before issuing another RSTA=
=2E
>+             * Preserve status enables for this initialization sequence=
=2E
>+             * Signal enables and pending status retain generic reset
>+             * semantics=2E This compatibility behavior is not specified
>+             * by the reference manual=2E
>+             */
>+            s->norintstsen =3D norintstsen;
>+            s->errintstsen =3D errintstsen;
>+        }
>         break;
>+    }
>=20
>     case ESDHC_MIX_CTRL:
>         if (offset !=3D ESDHC_MIX_CTRL) {

Reviewed-by: Bernhard Beschow <shentey@gmail=2Ecom>

