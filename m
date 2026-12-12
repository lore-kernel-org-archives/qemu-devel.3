Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC7B606A31D
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwEoNFFE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcBLQ-0004Kx-Of; Fri, 11 Dec 2026 19:52:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xcBLO-0004KG-2F
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 19:52:10 -0500
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xcBLM-0008UH-Da
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 19:52:09 -0500
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c559e9bf774so226049866b.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 16:52:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797036726; cv=none;
 d=google.com; s=arc-20260327;
 b=cdAoIV3LboRHkvNg4TEGVPH6KhaB9HadQnwXbeHWSPnzW3eSFFzJFs2LJK6Bjey6jI
 ul9IDfd4q37BwQyD/qpXpsQvU5jihUMakN7elU+MTQ3tF4tdypHmPNxaYsRGTKAwmYzI
 MW4WXA3MFa6/kLq763VyYHgkfPYdG93EajZ+UAw9gRynOAd5fNaBcrC2WNYYOUfjV4w4
 o63CAQRoqnDq/nzzDdpr5l+FG/+k+aQR58wJ+we8rhms6I8fZpwlQB1ZfHI242YCZqJt
 RthuTSadvnBAyFO8wM0K4/pUk5MF0JZdz7mpebSp2yQJxjUq5ZNvFa5Fq3PWq/wJEICb
 Xm6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=PdNY+M71y6ctatm1IRugHy8iPlhRzQ/miYkMX39H5f8=;
 fh=B22JtR9ZUsXUrdiOg5Iw9LSBCcKra7oUC9BuSyZP/90=;
 b=Q++S1tfEHPACMqYj7PJeygTRvn7GIF0MBT+/1WsdimFk0Gy1aK9iC+Q8qOFEBwk6zA
 KvmXweMkVAmn0o4ulPxWp9DFKb+8lexKAIkAp9qO1wpJQZDXDF+ceeY+Xu30qKhXxz9l
 S+GU0pip+PMUCKzPDAH/RTz7C8P0W8sWyet6UUl3z/OLyLu85CvcV7nu+nRADM6eU2gJ
 B8Mk0oldW1RxnUtPyuRPQPnLm5WUfygZj+4HHQ0y8RXmnl3W4FffiTaCSvWi+ZO58UNr
 rGnb40NKJAIqqtlPPqGjNAo1qSqOGt1gKii1f5R74qeiKRkfvNdbHXxXjwnOlsgZIMX9
 no2w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797036726; x=1797641526; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PdNY+M71y6ctatm1IRugHy8iPlhRzQ/miYkMX39H5f8=;
 b=MwEoNFFEkf7A5OYP9a6fO0KNPLmC+mI6I+Rn6PLJPUz0LD4jd3O3MdzUUR5zAXa5qo
 KhsxlBPG0V53W067vkm2Eb2IZqm/7RLg+lsIzn0jyzWYeSEb5WDolmmUMW/pfgA8Wv2Q
 raooo8mU5fHTQKuPG0hYD7XlWN3xoHQDzBhXNWNso1wM70X2bbVRSOdcy+obl61tPDVC
 ZTboXSql/MaB8rzSSgeqAmH2UDQTajHsTVtCbOvm4BaXU2b+UKB+VXN8f4HvobyH+4en
 wl5hw0EKREbIdQK60oVS45Dz0JB73O8f+ClxQ4D6oNbqN6A+oUmPuoWtUQZPOPZ2S4uW
 GJiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797036726; x=1797641526;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PdNY+M71y6ctatm1IRugHy8iPlhRzQ/miYkMX39H5f8=;
 b=0FLEMgI4LNLzmU7Di038WIwZXZCQG2D8vidsCODs3kagSyAC5D8tCr7WR2UQpmaHqE
 tJHlVtHy94DccCrR696Uk0qccc8MCrAxjM12TG/n8A6Hr4EMid24iJ9OCR8hn++fEnSi
 1z8TAJNRpaDdCqOaFOkZQoUa9+SgGgIQtxipsIvkerbRAankiMb8hKqBEF3SlLASayc5
 Zafgj1RiusjdsoqiO0XE02p9aDruynVkv9Nv+m6PcppVIRqDFx42F7GNPoD57WvtRFvU
 zoeKIQ3oEETN279RWjzhICottGutO2nBQNDxuDLm2oAAIBaGbnoXcJtaACdjyuiXzolv
 oxgQ==
X-Gm-Message-State: AB4q+uG4nvrVaiExbqZeBGWMEWxTEOrkIxomxiQUyq+s50V6boSzbPYt
 Tj13EuCdTY+BiUv8kngA5FKezezuFhB2u/1ztspjvTGNSrtv3aGuQKvNQ/5gDKo6GfRkwoE9RIW
 Xfh1pVnvCp8JxjIuEnfL4nhv2h5cY4Ek=
X-Gm-Gg: AZFdTZfmU+PsI+8keNQZ3wT1jzRuZGYesXSJEIzUpb90aMV57tCX0ORQPaHkjnsBdSS
 2H3RWTc2k/OaBd9tY8uy4GXnH/hSQ3MQyL2k8+R2L9iJa6UFQgMKsZ6H4Lo1O+D4fLqfzSFP/V2
 6rTpzCcB/NNdRogrU7/HBqvfC1hrTv5gvn73eRPWT4/tpg96irkMKU/eYlaeSuhcHmYDgY/qTve
 vdThLPA7CexbBsH4gTRFM225Gj/6lgDlH0OfrZhEj6SpQ9/gPukZF0uyMERO8S2g5FU4zGO9haq
 Bnd9uDL+0fykXgmLocVQflocNHnDMMKo/MQS2nQkbtZWxOXQX4v5oitPQZ2iL4Ijy4N84wr1Izl
 Tc72R6olNcwo5XqjulzHJhKIoH2q54raf3NUGaopGumPfEexa4iZ6mBz5mBmgpX9oX+46lpb+q5
 SpGze0iGOLahZZek3yH/9RwLu9kIF2
X-Received: by 2002:a17:907:1a99:b0:c55:699d:1b19 with SMTP id
 a640c23a62f3a-c55d1124df0mr328798666b.21.1797036725818; Fri, 11 Dec 2026
 16:52:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211225009.1269906-1-pbonzini@redhat.com>
In-Reply-To: <20261211225009.1269906-1-pbonzini@redhat.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 18:51:52 -0600
X-Gm-Features: Aa3M54oE4LS0Hm-rQaXa2H7cyrIzw3RWXTjFXw252hIbVqgqReITMpmb-r7Imrk
Message-ID: <CAHDi9tpuDeks4TL3qKfK-DTYU_damaXnEStkZHWcioTxGF_6iA@mail.gmail.com>
Subject: Re: [PATCH] agents: fix symlink .claude/skills
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62e.google.com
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

Reviewed-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

El vie, 11 dic 2026 a la(s) 4:51=E2=80=AFp.m., Paolo Bonzini
(pbonzini@redhat.com) escribi=C3=B3:
>
> Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
> ---
>  .claude/skills | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/.claude/skills b/.claude/skills
> index a7540c24423..2b7a412b8fa 120000
> --- a/.claude/skills
> +++ b/.claude/skills
> @@ -1 +1 @@
> -.agents/skills/
> \ No newline at end of file
> +../.agents/skills
> \ No newline at end of file
> --
> 2.56.1
>
>

