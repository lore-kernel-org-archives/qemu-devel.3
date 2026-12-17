Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB44D606A687
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=v93FhIgE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeBZ4-0006co-Fu; Thu, 17 Dec 2026 08:30:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBZ2-0006cK-Qr
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:30:33 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBZ0-0000u5-I8
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:30:31 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b7c5cd6c67so6925817b3.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 05:30:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514229; cv=none;
 d=google.com; s=arc-20260327;
 b=Dxf/HeoMht5HKVw0n7w+bn6SLTqIJdVoSKJUSD8VAKWPLRj3F0p0sRvoq4aUYiBeSf
 Z1IIotc23xN8HI7jfRYFHe3d7ZmjKiFnrRQFOhRfj0x9Eb8rYAYKnuBlT5lP5e+/P1Fx
 P4qzrtvKJN60XItCh5rIKZn/E1gFxfAAFex4BXtomeRfHBhzUe3qyTnu4+I4MERXILO1
 tWWTLKqGYfMRFSo6yAsXDj8baRhH/FRzE4qeRCViTSqBq8Lb9hXo9QHfGAJqCAh3zryJ
 c1Zik9QU3V6rdWoFh2MLJSzNUrOBuPQxDg7ZqWVU2llrPPtt0PmVZN6LIDOm8po4Hkmw
 LA7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rYilQq3RZJktaz8OKHrMS8XbLZCREcIWd8wl7xPK5pg=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=aGO0d4WIPpI2Bhmyszr0o+6Offnuk6Qv7BKFkvN9dvXC1L/PmS4Kh1Nks3fdrs53YX
 vkSfMJryWWuRXyVMafLNbwv2QaSXWnXXjrUpF3DML6UalUCBLrYEiITavWUpJC9nYeK2
 a3FyCvH+lldnu/zV9sRZBvl1NQ6wwo79JqWnZPMGWGXCBrCkZaUwerMz9tO+EPg9kWHE
 y6mrzttgqfuntJYkyX5UNzwYo+6aI88l5sKlEv9cu1oGd/KZ3ibIX1VigPPH9Ww2otGL
 IO9qXduTHQcUarf6mkMsY7QF9pGqgQ1KbKhWq4TS3cDCXwX0f1dCq7hTkhST2Hwqm3AG
 RSYg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797514229; x=1798119029; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rYilQq3RZJktaz8OKHrMS8XbLZCREcIWd8wl7xPK5pg=;
 b=v93FhIgE+nwydX1i7H/+rXoFsB5Uuid6tRq+GqIzbAOc1ZQL/yEKsy2C4LpmZTXpxi
 hD0MfQFHQHy/+kXLz7J2u7g27hbOwt7zQbqeQkVLSlBmNE8zzhUbWHhaEHeWAvVcxiWK
 kfSwL9CkjHKou9UW2ZHH2eC9wuMx1aIzF+BupEFWch/A6r+C0xgMqKR9YfN20BKWHqbC
 yyoPRmBY1nakhtBRx3gbWDBLeD+9fqKdSsc7v1CHnyUi/AMhgfaR52vATbo4xIRveI5V
 u4aO/rXDS4iPW9QIgPGK9YFrmy2VVPTUDa1GPSOCctNWSmZoaSy4ALfgKvDNGa7DU2vO
 NUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797514229; x=1798119029;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rYilQq3RZJktaz8OKHrMS8XbLZCREcIWd8wl7xPK5pg=;
 b=1JLAj4yYOmLPQloQ1YMEg5E8DCgmMMC1COJyrXHjRFO0+a6gPraoGkNWNULrnjBe7J
 Sf5yKiy995xCrxBE9WH0zvFPk0mRQJMG5K/5WLsXASu32R9YmzbsSHS38TlL8qrtAHTD
 e2n6SVCdScuXgnU5P0mf1E9e0idwSn3mwUME9w/HuSEmSn2raw/M66JlmHUfggdTr+q7
 S6H44agv7EHQBvMdiXJZ8BmfBSaatE3KViOFvyhwg7RBWShTVO0vp+ttwY/+80/YVU53
 c3uwOspPnTlZ6Rnq7HnAnMbfntWfX0dRjwCMOdpZD9iYnLh6aumo28YC5GiGeOoRsh/B
 NibA==
X-Gm-Message-State: AB4q+uHELV4splc9c8onIdcIOcXDjbDwqFHL+VCz8pZIT0bCFilaOpgR
 tAgET95tsLd2WhMA3G9zdcyOMPZDccjUe6/6+jzraoXCfZ7+y94qmSz/whwwug4Ye4ibvzZiKow
 qiOMbl8l11177fx+tPlifkIHlZ9p+VC7ECQ/gTd9YyT6FbK42ghcjvuo=
X-Gm-Gg: AZFdTZeFURYwE6jN/glmZZpI4HtxhWhuSKnVyThdXuAywz3fsJk8nDWqEtORRDv7A2I
 dyAKMlQ0FXACVfeEjzxDkcJUk2S1MFXn8J0qNCnqI36sFCjU9t9Qck76UeYEnrhW/lr8g5uFdy7
 QiMTNsMSaFdODJGEusTfl2AMhVADwO5cU7DPIFcbkg1PBRl4WxXD4jWaFdE7XXOwUYHqRfZUd4a
 0sGo65paSKiTnyyNJVLzKGgpKZ9o72w58psD29Q9h+OvY92fGwu8tsxI7yxrO4oUWbDLbz6TsFI
 jWODcxMtqWH7cLMIMSK2W9Zqzhabq6EhIZUrNAA3ARtt/YOuBamIbIqdfFTcZbs+zqPmMWPyQyA
 UGPsqdSQsS/uf/ylRGSAw/MZqyxdTEBpZsWeSvOHGPO2Fx5BKz98WITQxs8dwA97wEcTrrm6g7p
 EvwePA26PKh7zxttRiGd3wb27gp8eSTB+N/ngghstXqg==
X-Received: by 2002:a05:690e:138d:b0:67d:a49a:5ff9 with SMTP id
 956f58d0204a3-680bd5b5731mr568307d50.95.1797514228955; Thu, 17 Dec 2026
 05:30:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203174507.165714-1-boxzxd@gmail.com>
In-Reply-To: <20261203174507.165714-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:30:17 +0000
X-Gm-Features: Aa3M54p2xffQz3btGL28MnLSScrvPF1_ssyDbu248g1JrMAZDQc4CCpj0jRKQsg
Message-ID: <CAFEAcA_tKrUGDHg2o2yeQhyw_qwoeKDVXcH7HZQ=4n1E5GMOqg@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure
 GICR_WAKER accesses when DS=0
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 17:45, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Guard `GICR_WAKER` reads and writes in `hw/intc/arm_gicv3_redist.c` so
> Non-secure accesses are RAZ/WI when `GICD_CTLR.DS =3D=3D 0`, as required =
by Arm
> IHI 0069B =C2=A78.11.26 (Arm IHI 0069H.b =C2=A712.11.42).
>
> Reproducer: https://gist.github.com/canxin121/dfd77677accc15c852d8e8a69c0=
3919c
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5098
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>



Applied to target-arm.next, thanks.

-- PMM

