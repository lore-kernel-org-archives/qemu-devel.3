Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D20606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxLOi+2n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtlB-0003Ro-Ua; Mon, 30 Nov 2026 00:17:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <apolivodaa433@gmail.com>)
 id 1xXtl9-0003Nj-Ej
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:17:03 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <apolivodaa433@gmail.com>)
 id 1xXtl8-0002Og-22
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:17:03 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-3282db206d3so1398299eec.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 21:17:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796015819; cv=none;
 d=google.com; s=arc-20260327;
 b=lf62f+HRQTb3XO591xKyxXUoQ4RkeF63Qgs1Ik9Fq+M228DPVY5Fca6seqr4IocQTo
 mByQnhiHT6/PmsztFPXYfte34934yZyRDFXu3gLFyIV/B1VvOXymN0M8JfX2lGhkTqVa
 PPDx4vJkkL5W+Q7JOpFhKbBQW0lA0tKDi4Eor76Tu3b9gNjWleC00hAqnuHZZYk444QH
 0ey1LoOCI4zaT+PVdbyheILX9+Ar/E5MnMa+HmK0KX9d/xVWgeTT77EE/3ljIPcymGbY
 TSNd07T2GN409j6zL1qgZTt2TY7mf4RT3kVz6oloQG3oZgnkp19LT7klsKPjeXUvTGHQ
 p4uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=q1FDBv0snyNqTVLJwHKO8+S0dzjQSRFzmKqaxzuBHNA=;
 fh=jqGjMu6Y7XbO1tq92K42DFl9ulEjCPFGEndR+ckmKHA=;
 b=Q9eI64jqhrKoB5+B2fW5sgoVDtYS1rjasInqQgArVMFV/h9RxhuH+I3DlgEc26ac6U
 OuZhU/ZQJP0331Xa/LTiqiJJJuMhnuk6+F1s5we9pi5VkNIeFUHflV9Ql7Jw4mm/IKSw
 RWJGqa+H+E2edXPda6liTeGVMxlSUg5SSe9TghAugRsUJEnL9637Z3Ef2sC0P41DC/HJ
 SYvfGrOcJv0P9wA9+Fq11mSUXgPGHDcrXeUDGqvss8i4lTxVn1JbTzqshb1PaKdr5qWE
 d0RCWMw89MMtT1VrYXJhHLfhzcw/hF66i1V5SYZhOxJg8TB7Xz/9d6tyDNGiX8GrANJj
 SHtg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015819; x=1796620619; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=q1FDBv0snyNqTVLJwHKO8+S0dzjQSRFzmKqaxzuBHNA=;
 b=CxLOi+2n3hj0Zio/CR6WvXw4LiP9dLavvoDW+IehxuBYpxsKnRe4XtDyB1henbzncE
 ID+lnwnE+YYsS8qKPKo8c4lQpEJaHFhZwwAURrovtXHak3ev8Kbz2ZyTmqqUzd0YqJgt
 Ym01mtGsvErQM4naEd6TPY/aDoyK0Itk51MeTnN/1Z+YLvk+qscz0KJx2cpaHNsIPY6G
 WmjnGM99Bap2Jg14O0yC/mMg5bnzz8gQQzgPVUiocwYqMEbQ4hFxvB9zkS2Y5IIJYyG6
 Crw/gTmmwwLF4Sh/cdXajMituSHLspUF5hsH1thcMhoLPHljBFMjNEe727pfRVqgT/ZA
 YaWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015819; x=1796620619;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=q1FDBv0snyNqTVLJwHKO8+S0dzjQSRFzmKqaxzuBHNA=;
 b=Ghoc64P7GEqU5Yh6mmRixUBPvpuqX9ZSqXRybl9fHgJnysj9BwjtRfKE1Q3ZBuImK+
 iv9KoNuhmAeX3W5KHhfHlguDB4a9MxU/32754X43FptINdUElEaiO1sexjfCRbLvK+Mx
 xB+llS/wf7FsR+s1Sz5KqkZDHfw04hOggKt58id5GVUH56tK9Pc3gEOB+mP0pfP9kLDE
 VmErj0LKAsxGZDvBSFgzNrFl1EX7nqCoiAeZd/Uq6VaolU5XAZKH/rTCFuwD1xAFIh1K
 Z6415jcUmJyE6R9i1CAP4GiB37tr4gn2iiTh4gFcK3Ejmru2IztfpmA8btX3fKTTBTbV
 7iQw==
X-Forwarded-Encrypted: i=1;
 AL+hErEPyjqdzKB0wOfvrQKVVS+RL6Ki1asOD3fRDb829CdIRTeroxJP0UnF0L0doxnEPvVt5BwBqc4VoeQr@nongnu.org
X-Gm-Message-State: APuU4Z/o0oT/g4UM+Z17RC/Nyo3fvABC8geHjwysw6qWnAyVDKShgaUF
 G5/vtVenj+1mijiqMnUe+CdEvdc/aAd8tYdmh2JBwVCCtZb0lCy9jnY4Sa86LATuw2dYfm3wuNL
 5prYLRap/OogwAVrB2MZwvZlicQFjGos=
X-Gm-Gg: AZFdTZcmyjhHAtU2xenfhsCqo6YvfqRrRP2xr1YhPxOjg1M881Ph/w8g5nGbkI3X9+c
 1J+L+CiiYCjovRIZbTeekA2msQCOS6ieis2jyN/S7sodxtXq382WCR5Qb3Z6yEgMDmr75/gns69
 Ziy/EAPRR6dweLoV73trX6MsBDxQBmG1hQQ4dEDBbKvQ6ofTotw8yK3DRdDG5ENL64gCHj58r0m
 A8Qm+qPlCA9GfmBrXDd650GHE2dnNW2FLIQmd/WEHpNyp4r4ApruFOTkjzX4oWYSXUXSMxij+OS
 aeg9bX7o9tPPTCbNJsQU3djYfkLKW3+vMRqs3ULx0fefWNpVMZfTu61SkWnKWcaV36eyhSFdwkm
 5DF6MJyvbh8vE04pRCCiLl7IjNt1gznSaJjSaQboOFhnoNiMv9HiPxTNsxdGxy8aerQL3
X-Received: by 2002:a05:7301:1601:b0:386:c990:c5a with SMTP id
 5a478bee46e88-386c9900e99mr16596680eec.40.1796015819000; Sun, 29 Nov 2026
 21:16:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261016122113.226920-1-apolivodaa433@gmail.com>
 <050e339c-e1a3-442a-91fa-1f79aa9ae9c1@redhat.com>
 <d6a0a817-9068-417a-9cee-4e7b0c89786d@tls.msk.ru>
In-Reply-To: <d6a0a817-9068-417a-9cee-4e7b0c89786d@tls.msk.ru>
From: Andrey Polivoda <apolivodaa433@gmail.com>
Date: Mon, 30 Nov 2026 15:16:45 +1000
X-Gm-Features: Aa3M54qqbcUrG3kTe9rU-V9Zf_biFG_ohKHaTCaLDyGa-QzZVYm44v1gHLOVuaM
Message-ID: <CAGscdFu7H_dPJtXvcNvVLpqiTeD9Roo_8dnj8g6cWB2+xVRXew@mail.gmail.com>
Subject: Re: [PATCH] target/i386: Reject VPINSRW with VEX.pp != 0b01
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: Paolo Bonzini <pbonzini@redhat.com>, qemu-devel <qemu-devel@nongnu.org>, 
 QEMU Stable <qemu-stable@nongnu.org>,
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=apolivodaa433@gmail.com; helo=mail-dy1-x1332.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

> Should that patch (9f94fd68c89 in the master branch) be picked up for
> the stable series, as this one has been tagged as?

Yes, that patch in the master branch contains a more complete fix of
the issue than mine and should therefore be picked up for stable.

Regards,
Andrey

