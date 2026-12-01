Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4212F606A327
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uw1iHCgP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOCn-0004uy-3n; Tue, 01 Dec 2026 08:47:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOCd-0004sQ-EZ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:47:30 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOCa-0004JU-9A
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:47:25 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-679aeeddc6bso11624806d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:47:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132843; cv=none;
 d=google.com; s=arc-20260327;
 b=N+S+kThWxoVY7ORjwNFP++mYfoEjKUZsqRs7ZW32oPpSLMfbRWaJtMRXuic6nJ9PTM
 hwqC4BcQptZD07tsXYefOSJqvmMQyjUpDw/M1DfURzPeGd/rFJH9KZvyPltkkVo00EHG
 j+SWPI9+5DqszTtCHZEGvhHBOfbpnNh5GkB26F1xEEAC14yPZ2HDYQr8OVve7v23EBck
 Nrw6E4xWBEhjoSmR2YzkA49hCx6UUC4O8nfJ83G0ibL26gI0p9tmlDUtH6toMaLA3ziN
 07EcBDJRkplo2o3BGuwpkOTEWsHc+kJn1wrCtm3TbqKe0NYiihOJK1L7hVnl2gi3p4r2
 BlUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=dbI0otQP45fn3VTGVrCsMIqhnoTCx/nGro9ZR4rDvWA=;
 fh=H06K0i/MXxLMPCVr4ijxuFWIE/Z/xqrZ7ZhKDmviGyo=;
 b=lQaWvtAj6kILQfXSLOCBSF6fWRdYjF/tg7NjGmqoZxb6PNIy3AUhnEby8ZXNTmNElm
 d2VZKT+yviJXhZh4JJWByU2bgkWEA0TC8Y8eSSr0Buyqk9bozpAY4wcHPYKbJ+IwvwZw
 d297DSyCRl7lbvSC53Khngw1Anu/N78/C8U3AeqxHHFTRbVDY+j/rM/98w1C693BTaHD
 WeJ+tjVFFk7XPI5PN6iRkntM3hchaUVOHLdVpAi8BdM/8HeeSpwgupwUQZovo/9kNAjh
 QF9hKOn3EwiQ9jfO60yvtqKH4oFsD60N7TTw8VUJkae6tqzHA4foRUp3tqt3kOocmr0F
 ZFIg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132843; x=1796737643; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dbI0otQP45fn3VTGVrCsMIqhnoTCx/nGro9ZR4rDvWA=;
 b=Uw1iHCgPfb6uIi83BNjoxlu7x2TcXZKM8IOW2Xa1su0TLb0qXLLG4LC060zJdPDEFT
 zyfV0mwBO5BpAu3tDqaZLO/2Qy1Rq2VAw6dOZqoazXfoq1ixctc4CJIuMMqarz/YaSui
 hLlHpfos0jz56yeQYY2JjkVeKhH+2H/4CzZbCln1Fv6tMDZvzv1fd2DHizVRzW1OD8nE
 qi4mly+3TuhKFByxB04CtDaDylotDHXoCnRKxI8M5m3LRO9rgEQAFjP0gD7yGn2wIhmS
 Z1+VR06tTorDfFogaaGLbUwO/mG6kJJ20hRxcUOK3Cm31I/lsCYLU2L79xIuFon5Gk90
 84NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132843; x=1796737643;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dbI0otQP45fn3VTGVrCsMIqhnoTCx/nGro9ZR4rDvWA=;
 b=MkhiCar+cIVOpWIW04sMEFcdDThWnOMidZEBbJggW3hs/7Ai2OPNCDynAWDZ4hvSla
 NO3rq9iinQ4nWyWaP6F1q3E50c08cr30NsaM+azCs8KiY4evQqUQk56Ju7wgOml9Y2kE
 9ewXAlMmkwSeAihX8yGhPCSavbUuNz3R9+N1NYMpQwLv3s9CkvP5JlGn2OgMcxvQnbuL
 1bHQUE0hwWExL0w+AHr6MXDfSgwc3qS2MKHaXqF0py7wgLBzhof/X0SYAEodCHKBBJqc
 thCFYq2qeVY9O9Ie33P3oO7xfqduoroFLdxi3FFyUncdWNnxUpJlIrySm3IJvJQjQR8h
 kdKg==
X-Gm-Message-State: APuU4Z8vBvcH8+wRMHX0SawASZsf/gjjnxgFCoYxWK3/cNZ91l2Tno+A
 jkAk3R3qEBvK2RJwixmcrYmn9CaUANLeWTEzRwnwkbSxpdVtz6ePoOgDP550UXI0h6pRGGGRnFD
 dqcE8R0VhPoPZWTpqeJ6qRxzLasEAXGE=
X-Gm-Gg: AZFdTZdKi4C6JzbPM1KQ1ozMTaHKmoIiFmjPHV/+lPzEtHGIfKUYP8NQFudn4RgJrvn
 tk+dvtfuxTqRPsOyhOiBbdocJaHTFiHfQhaS8o56tvgHucGjPNPQpBXvvVJNJOyIFCW9dprFJw+
 R29B1z3eRhLyagqZQg7AjspqztdhXzq3op+T3BQVD2ELaLNNP18qw5MWglURA3GqkwpZRCkVbHF
 596HhnLFBqke0l9w8i6BluhQ0dmK4vrXg/lvAQ7xq9fYdlBSKf5GkHGPyD5MsFqViW/qLu4eru6
 VXksfWdzz9Q1b5EuGPlx7oStqqFfR9oDF2xQ3uLKpPTPAQ1dmgIhtN6QGpaxtBMHiKit0+05A+j
 TgX9i9QJy7Z7g3vFPaP6ttrY/qX+yyuL4f43/HkCjOpm2WtDjsds6UdkAx8W7bCZgVL8=
X-Received: by 2002:a05:690e:4811:b0:67b:fc8a:51b4 with SMTP id
 956f58d0204a3-67df44d8ed5mr8376726d50.81.1796132843099; Tue, 01 Dec 2026
 05:47:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:47:12 +0800
X-Gm-Features: Aa3M54rfNjDBr7wpXpFdoJ4srRqFclBUrr-1YkNB3ZLXQ5qw3u370LEPm-WwLiU
Message-ID: <CAEUhbmWZiyEP0tb6NJU6hHJ9FcmKDhLqzEM8N0ikHdbZut5HHA@mail.gmail.com>
Subject: Re: [PATCH 01/11] hw/usb/hcd-dwc3: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12f.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:07=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> usb_dwc3_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-dwc3.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

