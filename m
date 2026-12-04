Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D99606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=d1P0IroD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZSo2-0008LI-Em; Fri, 04 Dec 2026 07:54:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xZSnv-0008Jc-G2
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:54:24 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xZSnt-0000rI-BQ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:54:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796388857; bh=ABRnC0mEKlqlJn1YFAuReocAPZtehuB+M8dKh0mPzE8=;
 h=Date:Subject:To:References:From:In-Reply-To;
 b=d1P0IroDJMeallG4jHJ7DDAgR34hWazigJpztAs+H6z6YWLiOYYU9k9XhcYbzjVbf
 BXw6c6XtTZvtOgZ2ndrZmPX/mZUW23WDx7emEB+ISm0F4OMEKI9sSy3P3oSrlo4zjE
 sqmN/LizMXQDQ83WmPM9fp2epcdLG7t3M7RVmwHdmgZBhcKuYYCbWqbI8QLVmyGRsc
 Sx82i1c/b7GtqAZZMVn5HVAETni/F70n2lTPekz2GqLaEcTM5YirOMF4acbY6Nwl9b
 mVLdLDjqqUYYsX9sv4OMGeB6DugmLa6N3RV+lSK4ezsU1b2E9rcqY55fKBEhisvh90
 RyZIgvAzps9ZQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 1CBD11ECA41;
 Fri, 04 Dec 2026 15:54:17 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id E4FB74708E4;
 Fri, 04 Dec 2026 15:54:16 +0300 (MSK)
Message-ID: <1c6795d7-646b-474f-b1be-89013d8567ab@tls.msk.ru>
Date: Fri, 4 Dec 2026 15:54:16 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Security support scope of WHPX in QEMU 11.1.4
To: Badie Triki <trikibadie@gmail.com>, qemu-devel@nongnu.org
References: <CAAy6j2jPxJxVSak9U0AzaDC075zzvnwz7W=voOaf9hTpGfWpSA@mail.gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <CAAy6j2jPxJxVSak9U0AzaDC075zzvnwz7W=voOaf9hTpGfWpSA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 00:08, Badie Triki wrote:
> Hello QEMU maintainers,
> 
> We are evaluating QEMU 11.1.4 with WHPX on Windows 11 x64 for an
> isolated, offline Linux guest.
> 
> Could you please clarify:
> 
> - Is WHPX covered by the QEMU virtualization security support policy
> in version 11.1.4?

As one of the people who makes qemu stable releases possible, I can
say I omit all WHPX changes when doing stable updates.  It's been
decided this subsystem isn't only ready for security support, but
for any support in the stable series, yet.  In particular, in 11.1.x,
there's no single change related to this subsystem, while there were
multiple bug fixes posted and applied.

Thanks,

/mjt

