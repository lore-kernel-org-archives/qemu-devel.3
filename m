Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC054606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W34bxKLp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcP46-0000ny-5N; Sat, 12 Dec 2026 10:31:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xcP43-0000nR-FA
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:31:11 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xcP40-0002nv-6G
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:31:11 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so21322025e9.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797089466; x=1797694266; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7sX12Ou6kNrSDSniaV6nlUMNXfqYb5XkkKx2M7ii+8M=;
 b=W34bxKLpm7zr8aKVI0pNnbVv4CHj0tzMk725tbdQTC7I8fOp88TzO5JWakccy/V7ZG
 /uOT/UNkW/TKvQ31fUrggXMC9wyxSfWky0w12UcCvXCtmKtonU2AxkSBtwogxaPonuP3
 6H86pmL8SH23hWbDU3U7R7oLA26ni+00eQ3ejrzTgHqdNVM7qWQzFzRxk1b4KkKR7gkL
 8j8JnLXt/MTygs8rhYNXGGVvr5ouvWVoI4HuizfCTGqeLhkVQMhK8RheRUdi2eUwKAIO
 Jbq/CaUEAJf5xR2mcFqEIo1Yrcjd6jnixi84NsOiIfENn+wKdYlikYc9VvD4N0buNyse
 C1eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797089466; x=1797694266;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7sX12Ou6kNrSDSniaV6nlUMNXfqYb5XkkKx2M7ii+8M=;
 b=bSd3NblvgH608nT4NnVMjcTFp3jetP0iyFV+T0WIeU6S8TylhS+roXLiRuIjd1D+YT
 Ljon+t/0GfEqVT6o7cauWNmNeYXbzkG27izV438Oz6/XZj7NM1EZUNtC7g2eqfSpRKj9
 sk3CmZm1yIbBeLn62pNZJie80OFAyvN2cagy2CrvDrKsmO4wB27J3HJNrHd2kQ2Kah7d
 ROEyAT3vcyhN3k9T922VXEKl3Dpk83oDgeQmVEDzmguqpl22Xtncf0sY4sj7kDcDEm7+
 sW+JQoH/fyT02ttMcQXMyZ5B8JuMUrkcOBPSGE8bUReIE7Q/FWM4OcO+J1gmxAfxRPxQ
 /n1Q==
X-Gm-Message-State: APuU4Z8eu1+cp9lhJFhMlCzuohJ2Mqzu75FD6nv17ZKz3vcvVzBDQRES
 VpS2rr800ZyXEw5MAZglkgcwbppv+EuuHlXRhI2OyaDNAE7VT7sEkoIQ1vTbnQ==
X-Gm-Gg: AZFdTZdSvZbeLxZX8mW68Ap/k/lZ/ziSDC8ZbT+rn8X3kqGy9JdNxA+xMYhoL6EHRRu
 iXg1w1zKCtGc5MXsA4M0UNQW2yPoTwQXFy126vnpHcgPe+ciSZX46u13OWR1qzZqgF4f3sEHNSd
 GHEM0Dg/bI2UGZdZLxlAU0qkZkJGpaa/bqer8V85GJ2kNTiJLrAMW2OXAyxvrbraDXL5ggX0JYl
 MHmvNPcHN1APKnS58BtYAx0GlIJzx6mTFqRVBU1VURTphtt4qlBotBlYQXBazqjnP5a4D4xcPzI
 080ygsFqw4ZJB8cw0QqIBVVzb4Hy7z3wWQ6rXBK6/DTzMp3WqQSMIC981I92OXt6PjeDL/D3DbK
 k9u7tsp8bkVv5/PbhiqdEdR5iOchJb7RSgxzn/AjZJkEsmdwPKqLy/uiUnInlvJfxzstHjfTPdY
 t8wDDIY+Z75wcw0Rc7lYBMG/AJW5ybpGAitvlhV+9C5cThwJOpdm8TYmh671zP9a+tyvxoDv4+0
 s7qxoykocQ/X9rHuUj7rczrUN6RCNgmePw7ap4pWWbiFQ/NZUNg3p7r25aDgO+CbZ2g0q+05mXt
 v6y1TQ0ieVGGBEJe1G9hWKuRuynHcD9ONHiuT0up9yuMhG9WA+8VSlOS2l3SYO/iI9q/StFhfhH
 elh8hRSVq0yS7diT3sXDnrftnGMlbi1oq1pARDY38tgFUIw==
X-Received: by 2002:a05:600c:1d88:b0:4bb:875b:3d91 with SMTP id
 5b1f17b1804b1-4bc368cb804mr25949175e9.30.1797089466379; 
 Sat, 12 Dec 2026 07:31:06 -0800 (PST)
Received: from ehlo.thunderbird.net
 (p200300faaf37c000b5897a955b016b4b.dip0.t-ipconnect.de.
 [2003:fa:af37:c000:b589:7a95:5b01:6b4b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34243ce3esm16292301f8f.39.2026.12.12.07.31.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 07:31:05 -0800 (PST)
Date: Sat, 12 Dec 2026 15:31:06 +0000
From: Bernhard Beschow <shentey@gmail.com>
To: qemu-devel@nongnu.org, Radu Pascale <radu.pascale@nxp.com>
CC: Simona Toaca <simona.toaca@nxp.com>,
 =?ISO-8859-1?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 Bin Meng <bmeng.cn@gmail.com>, qemu-block@nongnu.org
Subject: Re: [PATCH 8/9] hw/sd/sdhci: Remove FSL uSDHC from page align case
In-Reply-To: <20261211074640.1458998-9-radu.pascale@nxp.com>
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
 <20261211074640.1458998-9-radu.pascale@nxp.com>
Message-ID: <01EA8756-D97E-4D85-8F4D-9C86B362F6A6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=shentey@gmail.com; helo=mail-wm1-x32d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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



Am 11=2E Dezember 2026 07:46:36 UTC schrieb Radu Pascale <radu=2Epascale@n=
xp=2Ecom>:
>From: Simona Toaca <simona=2Etoaca@nxp=2Ecom>
>
>Trying to boot from an SD card using U-Boot for i=2EMX platforms
>fails, because the transferred size can be bigger than the
>boundary_chk=2E This means that the transfer would end prematurely,
>with no way to signal this to the driver=2E The U-Boot i=2EMX eSDHC
>implementation does not receive interrupts and does not do any
>splitting into chunks of the data to be transferred=2E
>
>To mitigate this, this patch disables page alignment on FSL uSDHCs=2E
>
>This issue has been signaled before:
>https://lists=2Egnu=2Eorg/archive/html/qemu-block/2025-01/msg00071=2Ehtml
>
>Signed-off-by: Simona Toaca <simona=2Etoaca@nxp=2Ecom>
>Signed-off-by: Radu Pascale <radu=2Epascale@nxp=2Ecom>
>---
> hw/sd/sdhci=2Ec | 6 ++++--
> 1 file changed, 4 insertions(+), 2 deletions(-)
>
>diff --git a/hw/sd/sdhci=2Ec b/hw/sd/sdhci=2Ec
>index 781dedf254=2E=2E1b3deb3286 100644
>--- a/hw/sd/sdhci=2Ec
>+++ b/hw/sd/sdhci=2Ec
>@@ -679,9 +679,11 @@ static void sdhci_sdma_transfer_multi_blocks(SDHCISt=
ate *s)
>     /*
>      * XXX: Some sd/mmc drivers (for example, u-boot-slp) do not account=
 for
>      * possible stop at page boundary if initial address is not page ali=
gned,
>-     * allow them to work properly
>+     * allow them to work properly=2E For the U-Boot i=2EMX eSDHC implem=
entation
>+     * this would fail, so, as a workaround, make it an exception=2E
>      */
>-    if ((sdma_address % boundary_chk) =3D=3D 0) {
>+    if ((sdma_address % boundary_chk) =3D=3D 0 &&
>+        !object_dynamic_cast(OBJECT(s), TYPE_IMX_USDHC)) {
>         page_aligned =3D true;
>     }
>=20

There is already a reviewed patch fixing the same problem on the list: <ht=
tps://lore=2Ekernel=2Eorg/qemu-devel/20261104165927=2E678833-9-bin=2Emeng@p=
rocessmission=2Ecom/>

Best regards,
Bernhard

