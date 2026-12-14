Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D417606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhQOlDvH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdE6T-0005JY-Q9; Mon, 14 Dec 2026 17:01:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xdE6Q-0005IZ-00
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:01:02 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xdE6N-0007l8-Tq
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:01:01 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so4786975e9.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 14:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797285658; x=1797890458; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6WWMVfPTWuoMh7JiiqNLj6UMjKP6jqyD9TiFynkmXlQ=;
 b=XhQOlDvH2a0uE9v3cTnKQMZxjq3cTxJZmNsSji0j5gbyClj9+GwFeHAEoAQ7PSHlCi
 mqiBwCWTb377Mkz4FK/2SsP/YOmOn56uTJ4mMfG/VsKLCxavS6teX5pr4lR2awbys0iS
 KgrxI9khen4BV7baFdOE4m47l8A81YlkvL3A/wNgUpP949g0e6zJxjvP7xsvaDcJP1f9
 gbv6B1gdex20fXQA3wA68u7irjnOthDom+Wknf+8ufcKydQVCxwUflbab3PGo15MauWT
 cgPUjvg/WB2svAgsX3IvU39acI7agWJRgq8YmbjjLAcRra8YP2h/vRJENSY8l3jCaMU2
 XJXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797285658; x=1797890458;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6WWMVfPTWuoMh7JiiqNLj6UMjKP6jqyD9TiFynkmXlQ=;
 b=KqFgCuZ0EBEqdCgRs+Cfv4KMZofey6IIJxclaWB8atk0GLVpKzSBdtZzZbGMSZPQg0
 EwvOWj8XvCTRIfRX3OKENA+2CdTWRd74WDJ9n1AUtILPAbNUelN4sBS8DpkzyOh+Xskv
 ghxacGeTLZfeG/8EUGVAHm6hw0XZlht7pgk63XDYmUPqsD6Ip2NKvliyq+O4l30Nfur1
 PGert5YBJzCDN1C+qy1b8pnhgOBPhj79JhzSl2h7plQIMHqR2kmwhMM5F/Yjid7YLQ/q
 F8kbK9+0TIb47TKm+fC8hA96qjk4eiWmrP2xpdS+tPmlLaHHxH4uA8hwXGU7S8T0JURv
 dOlA==
X-Forwarded-Encrypted: i=1;
 AL+hErEOwJ2Mui3zvVj6urEPNPAVNotipSb2Ex5x52zrDSN51O3yyZNEhw2FGvGoYWrb6UY3dgwl+zh3xUqV@nongnu.org
X-Gm-Message-State: APuU4Z9tPfXVGpbSArze/+IfT3NZCORN18Ir2X93k5Pfp9h+HJcvTrRb
 WjSfoJMQw/c1hjb2X1thTLVRY/H7emtmhZbmMGd/pNmDBDjHgB0BTi8WS536Uw==
X-Gm-Gg: AZFdTZc1knoEO3MRRHMs3quv2+k6hvuwmnJ4wqILQKsehlT2sug/UiZsEt8raGs8Awv
 6sqcwMxbtNdT+4xjXSiQdaVKWzS9gqS6Vg0SoCSJSZ0bRR3QJID0mQt7m6QJdSpzCrfHZ6g1o/s
 EHDe3rarBRCnACkcCFxUpxvtZ4XjSqHtf88GRPP8PI0eyx88yUOyn0mXoYSwX3HQoHwcE7PqY9v
 R90vg9bW1cMA8hgqLFnVl14FzrsA0cVnAPxxVAjKs4ZksnFk8a/8L0BHRoDJHM+8lYVx6SnRfqv
 G9uTnpCvYm03zRDxG+INaLcglnuh+yQLX6OnKex1UVwv8UwHdB0hRvzKMmWCZU6hMkafn0iTI6Y
 yXGuGnMYdSOnoDqNmhT69NBFvdgXkE6UpyODO+sVeo/K3/LGjewRUDFm36YHTCFy/5x/5wJdeG+
 u7ppk1ewni/eI0QRucgoS4DSKxp0PO3RZ3+4WVDAEwuuz9GGZjmG3SasjTqrTisL8vG0kidb9Yv
 Kj3bm/ZggilsLFmgySWFm02a9qB74qFgVB3sfo0ZEhiQOJSwGXOQVJ7rNHxB3BF/Fl6KTfBKP6Z
 lg+tEAXcb2NRFbaZbADm0iH33EsZUNPdlQgAEcSkwZo9Hjweb+9otCBJT1YnHf3SJzMh28TWogd
 8ETs/sWYsrzQjEhrguXo0YnNN4XhCpv+uqxue4R0KMtPoZUEp4AEWPwX7mO2ZhUVONdFIlHo=
X-Received: by 2002:a05:600c:4687:b0:4bb:9457:3c93 with SMTP id
 5b1f17b1804b1-4bd8b7fda4fmr6009355e9.2.1797285658274; 
 Mon, 14 Dec 2026 14:00:58 -0800 (PST)
Received: from ehlo.thunderbird.net
 (dynamic-2a02-3100-24d2-4700-b589-7a95-5b01-6b4b.310.pool.telefonica.de.
 [2a02:3100:24d2:4700:b589:7a95:5b01:6b4b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm2304245e9.5.2026.12.14.14.00.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 14:00:57 -0800 (PST)
Date: Mon, 14 Dec 2026 22:00:54 +0000
From: Bernhard Beschow <shentey@gmail.com>
To: qemu-devel@nongnu.org, Bin Meng <bin.meng@processmission.com>,
 QEMU <qemu-devel@nongnu.org>
CC: Jean-Christophe Dubois <jcd@tribudubois.net>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v5_03/10=5D_hw/arm=3A_fsl-imx6ul=3A?=
 =?US-ASCII?Q?_Map_early_firmware_register_placeholders?=
In-Reply-To: <20261104165927.678833-4-bin.meng@processmission.com>
References: <20261104165927.678833-1-bin.meng@processmission.com>
 <20261104165927.678833-4-bin.meng@processmission.com>
Message-ID: <6F87C579-83E8-4EBE-B478-7212FFFA32E9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=shentey@gmail.com; helo=mail-wm1-x331.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Am 4=2E November 2026 16:59:15 UTC schrieb Bin Meng <bin=2Emeng@processmis=
sion=2Ecom>:
>U-Boot configures the AIPS bus access controls and the i=2EMX6UL SNVS
>low-power registers before its console is available=2E Its timer setup
>also enables the system counter through the control window on AIPS2=2E
>
>These blocks are not modeled yet=2E Map unimplemented regions at their
>documented addresses so early firmware accesses complete without
>falling through to unmapped memory=2E
>
>Signed-off-by: Bin Meng <bin=2Emeng@processmission=2Ecom>
>---
>
>(no changes since v1)
>
> hw/arm/fsl-imx6ul=2Ec | 15 +++++++++++++++
> 1 file changed, 15 insertions(+)
>
>diff --git a/hw/arm/fsl-imx6ul=2Ec b/hw/arm/fsl-imx6ul=2Ec
>index f72121e23d=2E=2Ec7f7e12341 100644
>--- a/hw/arm/fsl-imx6ul=2Ec
>+++ b/hw/arm/fsl-imx6ul=2Ec
>@@ -201,6 +201,21 @@ static void fsl_imx6ul_realize(DeviceState *dev, Err=
or **errp)
>     create_unimplemented_device("a7mpcore-dap", FSL_IMX6UL_A7MPCORE_DAP_=
ADDR,
>                                 FSL_IMX6UL_A7MPCORE_DAP_SIZE);
>=20
>+    /* AIPS bus configuration */
>+    create_unimplemented_device("aips1-config", FSL_IMX6UL_AIPS1_CFG_ADD=
R,
>+                                FSL_IMX6UL_AIPS1_CFG_SIZE);
>+    create_unimplemented_device("aips2-config", FSL_IMX6UL_AIPS2_CFG_ADD=
R,
>+                                FSL_IMX6UL_AIPS2_CFG_SIZE);
>+
>+    /* SNVS low-power general-purpose registers */
>+    create_unimplemented_device("snvs-lp", FSL_IMX6UL_SNVS_LP_ADDR,
>+                                FSL_IMX6UL_SNVS_LP_SIZE);
>+
>+    /* System counter control */
>+    create_unimplemented_device("sys-counter-control",
>+                                FSL_IMX6UL_SYS_CNT_CTRL_ADDR,
>+                                FSL_IMX6UL_SYS_CNT_CTRL_SIZE);
>+
>     /*
>      * MMDC
>      */

Reviewed-by: Bernhard Beschow <shentey@gmail=2Ecom>


