Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D38606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=XL3x1vwz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xearc-0002qk-03; Fri, 18 Dec 2026 11:31:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xearV-0002qR-TP
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:31:18 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xearP-0002cE-GJ
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:31:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=s7NleDyDP1odnMuDFHFelbbwMrNhr4CQk6P48/5A2Wc=; b=XL3x1vwzoydN8Wspsr7ULu8ylE
 n2gvp2x6j7uqwb/gVW8jHiTE1hQzkCDF7lFog/4TVN3qtHedPkbj1eP7xGPNJJHjXN0cEsnyPxH/n
 0dYWHaIWdbr9vTd5Hzjc3jYwo7PWtlZ613lBu5oFsVciQMHmnyp9Y2CdItiNVs/e6bm2AbxdSBskN
 PjDynGEKBW4wLwbOt8kfpp3Z8I7OjCTtd74Y8Ba8vKJJTnuS4peTNxbHQrsUCdQM4JMcjy6rSdG9E
 RWVT2JkROo4sSL392PG0GUJLUiEOacFRAV/9yaHPw4Gum0acXo55Qy1bkE9wGwGDwSAxXJxXVKseY
 y1wAFDPWbRPzg/GfhbvBV+wLJ8LhhHUMOaBwRSH6dOAB1jxe1gtEkFTo/CaxazD4Hgovi+Vdi3BWg
 oWpAE/yoGxWy74AUMq1zUZkgl78hcmH4pATZlyQqc19X6KIacn30a0ujKTvnnYUPiHy2ZatyjRaeO
 ZOCCIGyYY/IDMLu2Lv2dy6bgJcoLYlbvZTHapd3CLCDwAlRk5Vop+4SxGbSILtWpAYQNjue73oQY/
 Am/HSqf0yTruDIml81x7rpZn4QAMRJRe+55Xy4W+7X+tIS9WPuq4cGhqK71dUeWwPmDUboG4pEfWr
 0PYSGzXbIvviE7z8/i7wsY6PyKkSVqdYhgYqc7k94=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Greg Kurz <groug@kaod.org>
Subject: Re: [PULL 0/8] 9p queue 2026-12-17
Date: Fri, 18 Dec 2026 17:31:05 +0100
Message-ID: <5124681.GXAFRqVoOG@weasel>
In-Reply-To: <CAFEAcA--QjmKaZaDutpWUf+wdLdhtAv-mkd9jz8ZXVfefUKGBA@mail.gmail.com>
References: <cover.1797505880.git.qemu_oss@crudebyte.com>
 <CAFEAcA--QjmKaZaDutpWUf+wdLdhtAv-mkd9jz8ZXVfefUKGBA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, 18 December 2026 16:14:07 CET Peter Maydell wrote:
> On Thu, 17 Dec 2026 at 11:20, Christian Schoenebeck
> 
> <qemu_oss@crudebyte.com> wrote:
> > ----------------------------------------------------------------
> > 9pfs changes:
> > 
> > - Hardening against export root escape attempts (as follow-up on
> > 
> >   CVE-2026-93834, already fixed by fe9e30899ff).
> > 
> > - Optimize CVE-2026-93834 fix fe9e30899ff (by reducing contention).
> > 
> > - Tests: Add new 9p test suite test-9p-internals.c, which tests specific
> > 
> >   9p server-internal functions by calling them directly.
> > 
> > ----------------------------------------------------------------
> 
> It looks like this pullreq broke the "build-docs-and-tools-debian"
> CI job, e.g.:
> https://gitlab.com/qemu-project/qemu/-/jobs/19097028522

Yeah, Richard already told me a couple hours ago. I'll send a patch in a 
minute. It's just a one-liner Meson change for --disable-system builds.

Thanks!

/Christian



