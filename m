Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19609606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlIS1xtL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xelHf-0001E8-C5; Fri, 18 Dec 2026 22:38:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHb-0001Do-CV
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:38:55 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHZ-0001aU-N2
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:38:54 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38692f62b22so4827444eec.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 19:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797651532; x=1798256332; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=JlIS1xtLLZhKxHKioqCVx7Eg5YWE9DPi0OHYeE2FpGrT/EhWg5YFVqr6ZQmtN730yl
 g27yJCjdT5ssicIS+iy9MkCv28IzQzEvh2EYpaxCJXw5u6pUEKWjCUgMo3BeLaxUnYny
 gS3Hp64RSfl2yP14IYaxjaPXR3Bom3bpEVmN+xqbZY9zgHexY7acmP1wPAkpcKZO7ni8
 JeSW8Q/Q1JELk1rEnmNwz3uDTkLymhJeTZzuyiy8CIkoIA8kJTllz1aJU2KVuGR2qdyn
 ZZ+deRD8SbDwyO+aRLLISmEZ7yt3fHladli1O53ThPDyfUxargQygijY+HWvf+lBmUe5
 9hbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797651532; x=1798256332;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=XQ7ar2V0/Lnn1MAGQIrU9BvP5pZ4PFWP564kLjsMpiHlarsmCNmbg0db2eNEoCtRAY
 MOy8knfNKdm+m/h3+OGDBnGd2Kz7CDWx775iq0Jt7iAa2q6zfxl7HhpW6D6b6gYgDISi
 I41eRfi1I1Fm/GpbOHJFcHYwq86llG3TFBlfDtT0yiOb3gLYJp3THeV5gJeEn4OxJUhx
 +ggYuiNu5/HAZoQXMaHivcLoASctrvK6hca11oB7ruQgwWJHgcIn0Q2p1XresxdV9xyL
 VesNdn8AFGH6bx2eLqdUvwY8bv4dR8vGEj30x0nRayapoksP7Fq5Z9w7wvw7rKNC3kuB
 Ml7g==
X-Gm-Message-State: AB4q+uHVZJmYMwtTudSbPqokeQkP6hkKgj/iAiX2/Q5z6YbzT0X+fYjB
 fd9he9CWmzffuW0n7DjdyS7u1ZiFCaEJ2FPBl/TZIQD+UVFK7+iCZxI08ZNvfdlsWl8=
X-Gm-Gg: AZFdTZdDDfJBxmGicVtxLe5Ht/LKilGpY8MNadc5pOAZnjpJ6RLIlGyagkfeeqmXhfa
 6QV0lJd6qnPCizFjae1Sb4+M1rUXcd+PBmreyn7p0ze96bl4GcK8aa+ZSD9lVDX5XwziV86LztI
 h5seBvQO4pa/xM53W6kM/fYKv/7QlwVd0Tbg+iXRX9xahfA5+vH8Inkid1RWFnFlZurqcbDHIGj
 5OrBGdxXFKuKepYLUiSsa58UvJYYR7amIrUeGPjz992KtPzOb4czJqbghQGfHizjmMJB7M5Lbii
 q7EIvdY/C2OQ0KXleAuIMhfhrjr+OApB+8T/UOozXObeRZxEbzvLs/t4Hg77d1MIkSMgPtVVyDu
 J2k39rkp6B1QDV+grPqunASB6UV8drck4QuReEModvUDgZ/NREA0X1f3861OBVhOZ28WNYX446D
 seASoDXHQkYbyChEDZA+a331+tt2SdqSxk/jA8wKbgyK2LivMGs2ixWqYcXUI3rEbzFePa/xl4U
 d8FewaTlmpH6dpJR9cDCk3BW5EavcftvtSsSsqKOW7x5v38RrRhUiYS//+D1+gKVnhI0TVGdoJh
 4qTCEDG6LFngeGjubBv1FC0MiHbSjqmB41zALHBhFJ4oQXh2wjZ7+zVn881Ee7agtlMahtKEuId
 c3Cky9dSeOxchSQ==
X-Received: by 2002:a05:7300:4794:b0:35d:4185:5395 with SMTP id
 5a478bee46e88-38a9a045cb5mr903109eec.16.1797651531931; 
 Fri, 18 Dec 2026 19:38:51 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a300527sm1817911eec.6.2026.12.18.19.38.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 19:38:51 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, richard.henderson@linaro.org
Subject: Re: [PATCH RESEND] target/arm: Update generic timer IRQ state in
 gt_timer_reset()
Date: Sat, 19 Dec 2026 11:38:47 +0800
Message-ID: <20261219033848.3162593-1-q1969730106@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210094710.5122-1-q1969730106@gmail.com>
References: <20261210094710.5122-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x132f.google.com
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gentle ping whenever you have a moment to take a look -- no rush with
the holidays coming up, and happy to rebase or adjust if needed.

Thanks,
Wei

