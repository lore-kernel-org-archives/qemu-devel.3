Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BCE606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmXDG4ON
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNU7-00065g-NO; Tue, 01 Dec 2026 08:01:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNTE-0005cj-OF
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:01:12 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNTB-0002CS-H7
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:00:31 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-67da69e7c31so13124757d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130028; cv=none;
 d=google.com; s=arc-20260327;
 b=gPZVENXjWRlinLPfOdYov2dRPEbRnKpDQ8YtBozxfWDT+uTgWsToBKNyujFUerwLs5
 9zd3kgLJwpkdDGBCTGyihACydIriNVW3HcMa0KtZhLGYtbzl6WBQxWARrcXcrYN/SHzq
 42Ks88Zsi5hlMCeSStCO9hph/I1h9hHqGxY3x+rgFTre6pPgMB2jTqyn7RuCE2TE4h7Q
 m4SvPIa9gKk0W6CPNiLieliIGpMJGpzw/WpFCFuXZ+FA0kYCkfQVT5LqkcGMQeOYfcHn
 o1DkPqNFXS401a7BCFb19eSt9Fr7FhS8OQ2BTQN28IfpI/QKah1Pn0R1aGLMjXEDKLgN
 MArA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=4YQOD+T9qM2zx6NFaeuzt3p3wTxb0NxHoSsUJOiaizs=;
 fh=avo607sK5YgGgBiKEZCAQj7o04HFGh8If2c1iRV76OU=;
 b=ms8kizzZ62wr9PXBfUSLFxhUzf/HF2R9h55rjibN58/TDq8ZzVKV8XNXDcr9l16C19
 k6ePTYPL9HWbOUR0Dhw9P2lkLl9SOmxQz107XvhUH6FEQ00QVqQgW1yhwuhPtUo9D29S
 j2KZkU5R434ZS/OhDvjITka4ExaaJ201ZypHTA9QRFi49bB03nOrgzNfJh4GEVSvSmUw
 Jy86rfYyZnXKQRJJUdFVn7bU+BCiGajKrsr0S52klQ0n5jaqmqjs/Vl11UqnscLVt1JI
 XY09nvAbeeClfjkCROMDdsT7DPTCDLfCJypXbselo6U08Gqz8mYmKrX+vgxzPZWOEpuE
 Zc/A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130028; x=1796734828; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4YQOD+T9qM2zx6NFaeuzt3p3wTxb0NxHoSsUJOiaizs=;
 b=pmXDG4ONEYPVeEQoqwaC4tOR+qF9UUY5Nes0vqKiMla9zQ8CMCJ2/wO6T5NbTJnWU/
 HLX5DG50JsO5qh1awyGw/ga08YvCSjsnyo0Sfo1zIMfJORQdd4wfofSUMaqnsag01V3I
 EXzdrFIxF73JxS3uMHLFgkjBUkL99EnBTbmnu54V6NRR++fg7NdsqKbRyDy+3SdstCzj
 KanuUyHK3ZHfPJpd2NNmOB5/WFsoTpZfyQnHoLRAYTJXZFJThySjOnMx6rB3MafQrKz5
 pNaDqer0K3ZlJF/galJyNCokrlyNK7uDDVSSnU3CvLLSfIgxBU+O2CYrhT5jI89qAUPV
 8Ccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130028; x=1796734828;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4YQOD+T9qM2zx6NFaeuzt3p3wTxb0NxHoSsUJOiaizs=;
 b=d+QvMI7fvJcCLFcZ2ctsFlCfFT1u2xJwQ1NLsAoeIZphJ8nNO9Ldav6a4lMjTddtuX
 9gNKPNalGpSjn5aUpY0CxogYh4Trp2loTjG7bA3OsBDwIUBV0yYd69xmrX1LbISNwxvk
 AQTLfYTopgSwWtvSEPcAezCzSHb9f+i4IFVPds1aNc6cuGTsyqx9S0QcSlbMWHlZzGiz
 YdFdpAgd5kkdi26Yb1XAAkxfha7pXo4L4IZfhEp7RqnSp0jXgfCPkGaPcASgbR7JY+Yb
 kaxQIt/jjPfGltpEEPv4jAVV2JMS1unow0/9/LbcJFVZ/HzfPHQJmzvQTm++Ey8EXAgm
 HeqA==
X-Gm-Message-State: APuU4Z8RtBBvJtHv3PAfpKTrdEE2TpksOnr/h8Xg1fxG9qi7gUBDnjJY
 F8aOm+Lt8sFlaBSLITms9JY0Ju+4Y4WoLV89GV4jMKghGsgT0TKz5mj/vjUZ2tJnlq6Qf6V3+yB
 4Zd3Y+E5i8iZfGaEj51W2C4et2ZpkJ8Y=
X-Gm-Gg: AZFdTZfBsvTthIoG3E/35NhlJMHRf1FNdi1q0KD3DEtgSFiaXAEO2IlTVRr9VXBiT2A
 F/vMrmi0pLsYqLbVue606wWelTI2BHTywncM7vOsOmNiifAXLECBwIIngBmuNZKEXCvTaIbS5WS
 ZeLhGpAews2NJMIgEk0+gd5QantSQ9fYxVzbfaRQOHSVMoj6uKHTFq1RNqRYMQcpDWAE0I0RZoY
 SfAJXXTiv64saeaPCRp8aXUyhivJUsuRtkyYZfyoJW6gG4bHj+8iGJwKu70h9ElIH//6WEv75wZ
 O1nJ2h8fQLTW55feHa/Bp1Ro+D+4DtmnHDlkCAaRlFQZ43CIxN71rct8fUI7582E+MrySEr5qHP
 2p+n4GF7ZZPRA0n37lNcv87oiIOyXcccCIS1yDH2RytZi6OVb92qIWzBE5FmABBYI/2U=
X-Received: by 2002:a05:690e:a47:b0:67d:b7ed:2703 with SMTP id
 956f58d0204a3-67df44f8873mr17766936d50.94.1796130027907; Tue, 01 Dec 2026
 05:00:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-xlnx-csu-dma-cleanups-v1-0-6a56557f5428@gmail.com>
 <20261130-xlnx-csu-dma-cleanups-v1-2-6a56557f5428@gmail.com>
In-Reply-To: <20261130-xlnx-csu-dma-cleanups-v1-2-6a56557f5428@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:00:15 +0800
X-Gm-Features: Aa3M54ri99IE6dPGX3vTJfi1RlZkTgFhLf_tg5Ak3EUJuzoW4gjzJ0TRXRcgJcs
Message-ID: <CAEUhbmWc2a80zLaOqbYhwqpAEEah+zbqkxtXqvr5ag+bKo65WA@mail.gmail.com>
Subject: Re: [PATCH 2/2] hw/dma/xlnx_csu_dma: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb130.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 4:31=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace deprecated device_class_set_legacy_reset() with the three-phase
> Resettable interface by setting rc->phases.hold.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/dma/xlnx_csu_dma.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

