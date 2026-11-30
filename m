Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0972606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=burd.me header.i=@burd.me header.a=rsa-sha256 header.s=protonmail header.b=BOS9B8eb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5Mg-0004Pp-JM; Mon, 30 Nov 2026 12:40:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <greg@burd.me>) id 1xY5Me-0004MI-3S
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:40:32 -0500
Received: from mail-07.mail-europe.com ([37.187.220.204])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <greg@burd.me>) id 1xY5Ma-00068Y-C2
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:40:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=burd.me;
 s=protonmail; t=1796060421; x=1796319621;
 bh=j62rDAXQS6u3IDYQzzr9P5CrZk8Qlm2yMj6vLDMC8J0=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=BOS9B8ebr1W8RW8xehzhHt2Ul21j2T8KL/Czdrqn6e9NFPHJZ4szWVVrY3YUwcJto
 Y0zBNTnurG+QEGg/0nMUTque9ghCzU9taJXjaHMpWIIBw/aol2Hoaiq2dCtBW8+IY2
 7LwG49LF6a1xlUQBC0Se1q98fMD0Ak2cwfQa1iPxSbUrFsc0385jfFMMBh01sObcQh
 wgfYD1vBu1FSlpGOBcAR2gTKoyMOdahA2h5A+85C/URkNjufeXbVRsRClabdwze+ux
 iVxQVG/vpn3d7ASlc8jTA4IAv/ITYkz9vs/lBqczKO1Y8MrmLBGRhAoOZROdRk5dBs
 I6n/F/nYn1XeA==
Date: Mon, 30 Nov 2026 17:40:16 +0000
To: Peter Maydell <peter.maydell@linaro.org>
From: Greg Burd <greg@burd.me>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org
Subject: Re: [PATCH] hw/arm/boot: add NUMA memory nodes to the DTB in
 ascending order
Message-ID: <179605775758.2774182.3407625652623418565@burd.me>
In-Reply-To: <CAFEAcA_JOFf6_O6=w1DJOw_JCHSogzX0mhQKbnJFnV75Ziv1CQ@mail.gmail.com>
References: <179598212256.40590.12329204514708436028@burd.me>
 <CAFEAcA_JOFf6_O6=w1DJOw_JCHSogzX0mhQKbnJFnV75Ziv1CQ@mail.gmail.com>
Feedback-ID: 2668248:user:proton
X-Pm-Message-ID: fc0d205bb51e64d485cf2f5b8d7dc4fc305fcae0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=37.187.220.204; envelope-from=greg@burd.me;
 helo=mail-07.mail-europe.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 13:05, Peter Maydell <peter.maydell@linaro.org> wrot=
e:
> How do we know that changing this isn't going to break something
> else that relies on what we currently do?

Hello Peter, thanks for the reply.

We don't, and I have no way to show it.  Linux reads every memory node,
and EDK2's ArmVirtPkg picks the lowest-addressed one, so neither of
those cares about the order, but that says nothing about guests I
haven't looked at.

> If the spec doesn't mandate ordering here then the obvious
> place to fix this would seem to be in the guest software that
> is incorrectly assuming ordering.

Agreed.  I've posted a fix to OSv so that it finds the memory node that
holds its image whatever the order:

  https://github.com/cloudius-systems/osv/pull/1659

With that the order no longer matters to OSv, so please drop this patch.

Thanks,

-greg


