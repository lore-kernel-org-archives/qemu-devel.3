Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AB9606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSDjL8eD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfHVZ-0005ZS-3H; Sun, 20 Dec 2026 09:03:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <agarwaljayesh03@gmail.com>)
 id 1xfHVW-0005Z9-PA
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 09:03:26 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <agarwaljayesh03@gmail.com>)
 id 1xfHVU-0000MD-U5
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 09:03:26 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so1479910f8f.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 06:03:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775403; cv=none;
 d=google.com; s=arc-20260327;
 b=ao7/F+U71+Ev0mx0KhdYwtFq+VyIfRmXTWyVvri/hSunZjbcfimbjIWV7CniKtsOeB
 oiJSc/MrTmNwfV5kFiPweQ6GcMtzTq4oeDRjE1/LR2avoqyHv/F7xor1dQsZJBHO3diC
 IQy2Skr2JzZG8dC4AwMiB83ORiajbBAv/DpR+Z1Rzq6XxqQ3RH0JieDHXkOAEqaj2eQg
 qZanEtWPPopHIhvORtaeu77T6M7LxKgMSpLhs3wjkop8xp37fw31XDhmHedOIGItsHaY
 1St3GMs0OuVg/m/nXj7zHpDbGZtr7YXSVwmFWjaQ0pxx5vxLyyAzPY9+tn8XpCwWn/+u
 qxow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=YA1QV8570T+0V/F9hO8G4RcqflhdFLD3EtwNR0+S9Pw=;
 fh=aq0pfcE8jlX63685+KhdEOUr8ab020VzzHObuhi/suM=;
 b=eVYuSdWwBEfoP5masiLygNemzkhgsXqJ8O/V5MztxtRlVOznkgRl8VOrD46k/aLiW2
 hqY9p/OpnzmvKsG2ZRYG4BWByK5gtLAjm/vXdw9oLdX1zEenXiOy6S+GwDa1oIEfZZzo
 2yizoCA+pWZSiWHRKvtOWlG0razMC4yzYosZBh4XwZ/Cp8SPfiIEvN2YtLvqgp8tMzEr
 Bzptm2QX71FqBESEWSvlsNNJ8aRKb59XKShNxLHbMRz/dVR4XkZnA+S7qoukAmHKRiV3
 V1oQ8dotAOa9Gf1I5dbZVXaLIxImdPovApK5tqzK9BSuktrxc766SVaTlnkVWIPkB6ab
 qp2Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797775403; x=1798380203; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YA1QV8570T+0V/F9hO8G4RcqflhdFLD3EtwNR0+S9Pw=;
 b=mSDjL8eDZl+uNNY1DjFAj/cK0PZaiS0nU2yLH1vhMWwAGZoYY8eNMSPdJplcaQpcQn
 ugh3/NsI2lBInzgNGOzivaMbt4H/JeyBkQblVjTl8JlzbluVhrkomIMz+Vdlm344FVGC
 5lpgdYuWY/t4gD+2Xb20AKN3IRFU7x5tMYv4YDBjeKmbYxu5UXP+RlxXUwxODVbsxIIq
 luyAvkYGKj13ifKJ/hWIiwosp6YnYxxp8UyLHulIMQDXUgjiqiAHL23Svv1r3dSDz3JV
 KQdJhUBJxqoIc3nfsfHtJCLR4gg2UFKkYokp2KCgReVfhPDuy/7AC1kK0NP1y5P4eJHS
 14/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797775403; x=1798380203;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YA1QV8570T+0V/F9hO8G4RcqflhdFLD3EtwNR0+S9Pw=;
 b=VlF/g95SicM4m1XBt2XUxDAUqbbor6P+QaRkHRTjAzVwO2Ez5ZyXH2w/YK4ie42g3o
 PlaYoCIGCUFS6r0WnHRE3vT4e93DO0L2/Bz3B/j3sH65ktBvkClimcJkYbiRk01HCX0w
 FGL5IVWLuPtsmwwUNTgcpsL9KUcQHOKf0EyLqVpVZLzXNXDO8BZhyemWqQgvfPzb0LaH
 Nd48iIowKb78IQwqypohI5G+mw6ML5XJ8sA3FRiz71+GTprcWbriH1fvl6daX8VE7BWF
 ZurcymgUtgrJ4Uva/5XWelXpU+X7NMZxTDa+4rbPfIhorKLQeC/B0mj3Ix/RJAPcN8e5
 2YeA==
X-Forwarded-Encrypted: i=1;
 AL+hErFAJXSPjqN3nnuyZ/EQ/SALfr7Og+xAWZsTHSRn166HUiVIqK6c4ejJYQ1DE07yFZSURVzDrPNdJk/D@nongnu.org
X-Gm-Message-State: AB4q+uGagkamJDcxXLa8r7C7LqsnC27Pm9JrsWfTu5e3Z4Fb10YXitUH
 aOPjAVbtZ6aA+QjOyOUz3fuYA42BGozf32namezGcaql9B0pJ6r8l4ul5VfYuFx2JZXF69y0C19
 xc2WfJaoy5e89HV6fwZSDzROgSlHWx6I=
X-Gm-Gg: AZFdTZeiSH+42AjC+YIdaKks1vCWwY+d4XxK79JpJ4NBy3Z5p2mE0273k90YJ68K1NU
 tSzfY3QVc707oXyt2VeNUQNlujesu7bhmTz1OlzF43ELk7ZwS7fxzI30dhx1I+y7NhKarEKAubr
 U1FuuBw0FjFweJPYheFez8canfu/aI/06tbXWFkUP97xMsnjTQwCjEumLxh+eJibYEBAhzonbqu
 rtWfy5fd1wVwKJc5EVjv3SVa1hXTv8ExUyoqr72F9QUar3Y6mtrOGara2emKMZZ1Q92q/uSOvcu
 M0sy/xJ1AcmmKce4RiENE9q6/LMKUxhzvOfs+N2wMMZnqiMqwUHaDu3FZs/HhGMODy9aFsHNZNY
 N4zpFG3Wu6iM2rBkJXYeikim4ZHBHsfJTzGaTWw6kMeDiJLTMgrOi5yDKcYeasxOiNkzlPjdicO
 es5LhQ
X-Received: by 2002:a05:6000:298e:10b0:4ef:7b2e:6aab with SMTP id
 ffacd0b85a97d-4ef7b2e6c88mr3691229f8f.43.1797775402895; Sun, 20 Dec 2026
 06:03:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAFEAcA_4+PcP8f2DF+mtjkO5iO6eU6C6R6hjfBN7dg0o_TGPiw@mail.gmail.com>
 <20261123144943.9630-1-agarwaljayesh03@gmail.com>
 <CAFEAcA92futWE7aK_ppeBan7Fgr+SsemmQ0E+sz5hFX2hfq7Uw@mail.gmail.com>
In-Reply-To: <CAFEAcA92futWE7aK_ppeBan7Fgr+SsemmQ0E+sz5hFX2hfq7Uw@mail.gmail.com>
From: Jayesh Agarwal <agarwaljayesh03@gmail.com>
Date: Sun, 20 Dec 2026 19:33:11 +0530
X-Gm-Features: Aa3M54qVGmPLB6G1vKZcTEbIYxSu7T1LyDLHx5xdpyB24MYSvR8mONLugxWyKlQ
Message-ID: <CAKUa1oEhjaBXB+tNM99pgG0pjOCnaw+q7Co8YN-yzhNhZQHeng@mail.gmail.com>
Subject: Re: [PATCH] hw/arm/bcm2838: Route system timer interrupts to GIC
To: Peter Maydell <peter.maydell@linaro.org>
Cc: philmd@oss.qualcomm.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org, 
 s23adhik@csclub.uwaterloo.ca
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=agarwaljayesh03@gmail.com; helo=mail-wr1-x433.google.com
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 at 20:30, Peter Maydell <peter.maydell@linaro.org> wrote:
> Hmm, that's quite a lot of devices. We should fix them, but I
> suggest you have a look at whether there's a useful way to
> limit the amount of code-duplication involved (e.g. use an
> array of splitter objects and a data-driven loop rather than
> open-coding all the creation and wiring individually).

I have sent an RFC doing this for uart0 and the mailbox.
Link: https://lore.kernel.org/qemu-devel/20261220073834.11619-1-agarwaljayesh03@gmail.com/

Thanks
-- Jayesh

