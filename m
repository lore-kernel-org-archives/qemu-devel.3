Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF43606A692
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxYPiLo4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHhi-0004y2-1Z; Tue, 01 Dec 2026 01:51:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHhf-0004x6-NH
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:51:03 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHhe-00088b-25
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:51:03 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67be9601f31so9790323d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:51:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107861; cv=none;
 d=google.com; s=arc-20260327;
 b=c7gu2WnzjQRThwUlBQMNWuqqm9xjnMbTSg5uSpCI45j17qKAuqZbHm6yNdpYhdit1w
 08wcIH92nHr8hObT2EuHQLPnDeqcW6UQIM0XnS7/ww2VdioN5arhdkGMmow1sfOeghwU
 HeuEi/tXgrONNouf+EKdJ1HB7SmxlWYaDZ4fQAR4vMBzoTotLwkT6QcrGSU2bQjYx5dJ
 mnKrJMqYOsXBZYfKDVEpeaDo4yw/nRj2RMDgyzDMW0cBwCODmnMYU9iLyUNWcAL0X6R4
 MAvENduI+ObB118Vo6AHt7ChDGDISYkgjjLSk3hb/T0qx7Pb7Ppgt0FRbUAclqZ7Qv8X
 Qx0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=4uD0L0VHFWD6f6HOk3uXeHbgRmH9jexlDdFXkodnW68=;
 fh=tJpRG1/HUqnTWhLiPJfR6yR8zNwm5TsoCmbS9lhin5M=;
 b=AXDAMrbQp8N55O96gfMrXIco2H4+mgbPFNdHmPOjBSLPHMhyDa8BD+U7rNGOKP1+QU
 ekon/Q4xmT+zsjpsMzI0L1jQExS4P1ko5E1zABuWr/eWS0w7FuYD0ZRkMJUgfrZwbpjb
 tfQinOWWiGFzJtfwGlZknf51LD8z9W7a1AZ+ZT7gBba0IDgGYnHDV3a8RzFfY7Pl93pD
 jXiFeAXLkTXIETbFhXBGKnIE5m9rRgUVT4sZd4aiK6aOnQSN9EwnpP27KqEFGbT2VM8F
 f1JC0nnpsxdlQaa1QLSGJfmMQRin5U3bSH0ZCOJEekiWDe2XyRitl22I3y89l9ghliSe
 W5tQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107861; x=1796712661; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4uD0L0VHFWD6f6HOk3uXeHbgRmH9jexlDdFXkodnW68=;
 b=GxYPiLo4wA938rlsCJGAnk+mEOESz46TF9G6IeirmYHOR3HIyughlur4ggjqCgaKrt
 XB53MTE/DSW1lU/J7vA7z/LgQ1V6b5K6/KkohSQzHe/UoJc30uUfjjPc083IrStzlm7B
 qD1MMKTlilChC2b7aSPoRil4q134VOC7B+h/9Np9JAb4okJ9l5jnbib9E3iwRlvk6k7Z
 jcTpjqUm0ximW/txazt99CEz//1yQfP2u8ZOkpgB2hHA9djgDWoCkA8dwucRvABduK8a
 kpXLKrhyF+iSRUyr4duSXdrmT5tXRqeu1Le0EMX3U20TRl2LKlOdFJJZcKK+f/n3cZoG
 p4bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107861; x=1796712661;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4uD0L0VHFWD6f6HOk3uXeHbgRmH9jexlDdFXkodnW68=;
 b=GkwAAs19mgYnIpz6H1Ram5Aq0mxHTKWeaAxTg82n/M0abWplRLXo2eDehXXXSS6m8z
 BG2L2GK0ckpuDTzdQYKNP2W8O82WjCvdkvhvTY6Y+rSepu8eLTq+nl0kWu4NZ/8mivHB
 LIIfvC/EWhfj6Fj/9vMJPRjwyVkkSpRr9vy8U9Je5sijpoMuhdcAw1DHH+fn1RrylVAl
 LkoTd2pECh4bJhUFPAKEEzeIclTVridHoyCI9VEZkTwu5Wi6Y3raiTHOOB2S5uVY1x1/
 yUYOSHHd2IQCPKDv/n7VOqynAs5njx3w8Bb7Y2Lzfnen7VdJvnRfJ7qpRbzw/ESZjegt
 bklw==
X-Gm-Message-State: APuU4Z8NdBFEW5RG57L+/bohcvAVADQTPbzBv1urRngDUP1MAWJWO6cu
 Dj8o26CkiKyvKfyE9JrAMWTbGQJotCg8Z6ufQZGz1TBzsVSNXMwoxI7vH3je18cJ3SCBFX4FP/f
 Ixn+bI+e8fZgxW/dcU/V23kyp72JYIJw=
X-Gm-Gg: AZFdTZffr9LZtezXqRVEtKuarSxQq4Ao+/FwapPmPdGsr8vXU5bA8ndNVyBTeIKopJo
 nJVeSQg78viiLiPicg+l30NxPvt90LIx3dZyn2phJjhf3ZeRKfHcc9AH9L9WFDyR/em2lv30Yad
 BQA0KjwkpqY/hWa7NhouvyR3VBCkWgxRXCJjny84kOGIU3d3jdfytGcxD70o9LF5wut9CemAr5D
 Fh1krMNBGvoMV1acDNuzo19cg7Ake8EspdBQcCfsvZauJxNZivTQvN6zUlDu/pByInZ0IwWfhLS
 41Fl2+TuL3V20zbpc3fEgoqD0zQfxB1Jlyb7D3zh7BDu7vWXK/Lbr4m1OqqXyxotM/ypkhgv3MP
 zaKHydHaGty8Q6fb9j6T5+/3dEVEq0WmP6SDaVKcAlaVNzvMEiJK/GygcJBhgrds1fQqBcH8=
X-Received: by 2002:a05:690e:12cc:b0:66e:54a0:cdca with SMTP id
 956f58d0204a3-67df4453378mr14438959d50.49.1796107860768; Mon, 30 Nov 2026
 22:51:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
 <20261130-block-resettable-v1-4-4abdcf28df01@gmail.com>
In-Reply-To: <20261130-block-resettable-v1-4-4abdcf28df01@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:50:48 +0800
X-Gm-Features: Aa3M54p-wyI2PcPcCfPYdCaWOD1RXIKr8MfYHAQWmuonpu7-FcdTCixZHMzyh3w
Message-ID: <CAEUhbmUsLUVDiWrX-YW7rpp2X5034PWA_9h+TnwZkgO1txXi-w@mail.gmail.com>
Subject: Re: [PATCH 4/6] hw/block/pflash_cfi01: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Laurent Vivier <laurent@vivier.eu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12c.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:32=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/block/pflash_cfi01.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

