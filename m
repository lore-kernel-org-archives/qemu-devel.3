Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1B6606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU8yPGmd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaPUn-0003MZ-19; Sun, 06 Dec 2026 22:34:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nayeonii.kim@gmail.com>)
 id 1xaOU2-0004zp-Ig
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 21:29:42 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nayeonii.kim@gmail.com>)
 id 1xaOU1-0007dr-4p
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 21:29:42 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67da3d03263so2527286d50.1
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 18:29:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796610576; cv=none;
 d=google.com; s=arc-20260327;
 b=GLlTWLsQlQaP/hWgSjTdVcCYW5viqpi0bdwgaswrJ7bz2vM4Ep+nDDZylQyjaWAAXg
 t//qj6qhGK/DgEY4KxjEIQJlNTjnc3iEZfIFalOjwgANu+3s6SGS1O0Avq9/yJzAUA28
 uzwc/g0JDcJgiDAaC5fIh8q81vZuXIwSTzIzN1/dMWJyfU1saa4iL3II6v1Rakmcd+tm
 U9G6i65Q7JWGyntUtNLsTM4uZaRinStgRmPJoMkmvrBalKURkDo9qqDbv3MWE+C8s2IZ
 MlBqe9KDO6xXO846X1Ijwbx/sAqyfpRelv/9aXxWq3BfpkVbm39WZb8rqsLoS2p3tInx
 v6fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=KR03Mi48DIS5Sk228HS0XpVwb6dWlc+xiK8AZzfsIp4=;
 fh=wEOn3sPVf5vjXBpByHtzKDuXhWiH1IMe30DViYG+lNI=;
 b=Kw5skTyj/ve62vZZZoKp4zor3t1DVlrTbXWxLBfYvAUf1S03fZM4+XW24yv+kK75z+
 lMonDzc/Q2pgcr34OU32gfJx3L0Gt4pkobJnsh7gQGEGbCn1yklaewD2kwz/1OC4NtVL
 fk7A3LRNdUqrhpvxKThL362Y5VEHgvc1MU4yNXQ/+NhaCCTOjamLX8A/0IadvjTsu3gU
 yKKhV8kh1T2IexsjOoE5DgH4GqWt410DPZaBn7dU0aywwoXYMGMCpDauYHIjJmEh00w4
 jAxspy6ZxnMUREqA136G+WaWfLKxQjuO9k3zP9jtmxRL2XFC6HidLaYWtN1g4MFoX1i5
 fPDA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796610576; x=1797215376; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KR03Mi48DIS5Sk228HS0XpVwb6dWlc+xiK8AZzfsIp4=;
 b=CU8yPGmd+bdfwybV97m8Jkn2KVTIoIGFfihiCWBcY5HBePFFhztP2NJWjk8tY/Tpid
 cWvwcp/MkbGghYUFl0stG7j5cx+SkgBmU9xuf4Rw95gwJQA7KgR6qNUYDMNs0VU86l2v
 ImH3yYWyEUeBPTax4nPNyPB3cygaDqSFc7D/HBQL4KpDe67qHHtq3Wq2UAgLkYb6umwQ
 Q/joN+8S6M7MJbmdvZ75+mgeuVDZkYDRuUFkeJ1g2IreDx1pDPMHR97ddSXS2ixkPSQZ
 xw3eFWqz3JpCOonU15xmKDNEEypVs4LyZ1v2+H44hZ4PRQfpVB8jkKpLstp8PvP/qAAC
 tiEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796610576; x=1797215376;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KR03Mi48DIS5Sk228HS0XpVwb6dWlc+xiK8AZzfsIp4=;
 b=1tNc82++Mu81tEZFBH8fGZPZqGH+Kc16IAkBCMBbuZXeiQ3CkK20OddaHxDpfBi4hI
 NBrEsonc3pshrmHs36F07Nz3UhbfLj6iTkPAo+/eSk0ZXlKLXjvNniTsGJx9biRs8zT3
 WpX2bsYhEx4GlydCOGahsBcQcHForC8yZ25DK+wG4vZDWuk1iDKuyWqJslh9ZZWQcKMn
 EcBfl2VFed8cSxovThCXTN3Eo4oXdDyt/CM2xYOuFwQcXNa9PnUqShrN1gwiNBdDreAY
 FaBm20DJfpqXvmAjaLk13nlEHTWEqpHCebiDQ/DsaEg93+W2lF+0bYx7kOUe2n8qTwfE
 4oVg==
X-Forwarded-Encrypted: i=1;
 AL+hErHXnf/fUA2nCByD5iAn+Jx9zu0WAgx7UH39q8iO+G8me/LIS4D4gLnsgS00EEpfWtR4ein2JT5XEHkS@nongnu.org
X-Gm-Message-State: AB4q+uG4gmRnmDZ/bmZjWzI27WpwDCrp8ZPYznrY7+OlOzF4k8GKC4/8
 kPGfFK4Xk3Ae8F/bQR8eje7WmF5eIRl4MNl2MIh/GzVFHXzonrKsfm4P/8cd1ZPBVX2ZGQDpLQm
 o5fscM3UVNO2VBUvuTcuS6wUajUWSfaY=
X-Gm-Gg: AZFdTZeZBC8NNAmclu3x6tGZHJ560fia2MO+1LTLjWGMOCj9o2aJOf295xMnO9B/VUD
 yujfO9L+QC4D4xSh/SAxkfxH9BO7A7YqUBdoLeqxQI1zTTi1Ravs9nvSXXZyOBYSEhn6tycz3r5
 yL1gA89jiCalm9KsAfOZTaI5PDI2ywlVpVmefHcKAZ1JN3P964D+8q/xToGk3qsKN2V/3+hQDc1
 WdMjhwx5VetOkWydFAFAWVWbdf5qK0lN9Cxq9rsaW6jfM2uyzMFqbVPo9/m+9HqFFUMF7p7QDoo
 mblfIxqp6SmPR4eE3DXiALdAAi0EhdDlobeEL50HTOVybmoBTWxmUd6kanV6xjtjV4oEJZy5oEM
 m/33Pj9JYnmK3QFXLDLLTy2KN31i2/OmOyOx0YfUTqQ2h0w95yEBsi9tzAw==
X-Received: by 2002:a05:690e:450c:10b0:67d:bc4d:450c with SMTP id
 956f58d0204a3-67f7249da66mr2250685d50.161.1796610576212; Sun, 06 Dec 2026
 18:29:36 -0800 (PST)
Received: from 688775199797 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 18:29:35 -0800
From: Nayeon Kim <nayeonii.kim@gmail.com>
In-Reply-To: <20261027060153.1842910-1-stanleyjhu@google.com>
References: <20261027060153.1842910-1-stanleyjhu@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 18:29:35 -0800
X-Gm-Features: Aa3M54rNiS6N1YsYVSG8fvnWuuaOD8cyslJmMgEcfENIMFpg8BcsqMP9MwQ4_yE
Message-ID: <CAMFh-jxKP_UPrRyYMY=Uq2CDTT49=FpdPWBvm2LJNg_qa4HyfQ@mail.gmail.com>
Subject: Re: [PATCH 0/7] hw/ufs: Add RPMB well-known logical unit emulation
To: Stanley Jhu <stanleyjhu@google.com>
Cc: Jeuk Kim <jeuk20.kim@samsung.com>, Jeuk Kim <jeuk20.kim@gmail.com>,
 qemu-devel@nongnu.org, 
 qemu-block@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>, 
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Jinyoung Choi <j-young.choi@samsung.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Nayeon Kim <nayeoni.kim@samsung.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=nayeonii.kim@gmail.com; helo=mail-yx1-xb12e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 06 Dec 2026 22:34:29 -0500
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stanley,

I tested this series on top of master (2bfbe39d0fff). I had to adjust
the patch context locally, but all UFS qtests passed after that.

Since patches 2/7, 3/7, 5/7, and 7/7 do not seem to have a functional
dependency on "Support for Zoned UFS" v3, which is not in master, could
you rebase this series directly onto master for v2?

For RPMB test coverage, it would be good to cover the write counter
expiration case (result 0x0085).

One option would be to add an x- property to initialize the write
counter near its maximum value. This could be addressed in a follow-up
patch.

Reviewed-by: Nayeon Kim <nayeoni.kim@samsung.com>
Tested-by: Nayeon Kim <nayeoni.kim@samsung.com>

Thanks,
Nayeon

