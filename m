Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C783F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=f2C28yc4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeZ5N-0002hZ-Tv; Fri, 18 Dec 2026 09:37:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeZ55-0002gL-C3; Fri, 18 Dec 2026 09:37:15 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeZ51-0005PL-4y; Fri, 18 Dec 2026 09:37:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797604624; bh=bj4Re67Tv/1ASZkB/61hCAVDlQYBp1T6tBios8iu17A=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=f2C28yc4mKEU/FcZPShyz0zSyv7hQt3Z7Gh0raWl3hWjlNup4J/tXpXuNAxn0GKl3
 Mnud5dde3QVlexun+O/WiFjYeUAGiCiB8B74nqrzn2johcqb3bUS+M9lsU3OMtFxzx
 IEdzPuG43lVYdLydePRKtKc9ELUiW7i+0TTFyunD3fDdnxaKdZ+Zp+DdHuVQ4kw+Vc
 +emO89Gv3hteqnzKPPupX8VXL36/GYGCIjN6wuAfr4I2SO+mlexQg8x0ob9iWp4kbW
 gPvPlOy7OKcMQwPpA70bR+5JiQgSwku5cmOW/6iSnPMxKQu6O6TALG/ivuUPhFldTK
 iJj84c1QeKHEQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 4BE631F1671;
 Fri, 18 Dec 2026 17:37:04 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 34E8C47C775;
 Fri, 18 Dec 2026 17:37:04 +0300 (MSK)
Message-ID: <b4184a77-2fcd-409f-a264-dbf3f2bd76d8@tls.msk.ru>
Date: Fri, 18 Dec 2026 17:37:04 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] 9pfs: hardening against export root escape
 (CVE-2026-93834)
To: Christian Schoenebeck <qemu_oss@crudebyte.com>, qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <cover.1795447869.git.qemu_oss@crudebyte.com>
 <60e1280d-d65b-45ef-bda6-6752327a1085@tls.msk.ru> <5154009.31r3eYUQgx@weasel>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <5154009.31r3eYUQgx@weasel>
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

On 12/18/26 17:33, Christian Schoenebeck wrote:

> I deliberately did not send any of these patches to qemu-stable for now,
> because they are not exactly fixes, but hardening patches.

Ah, thank you for thinking about -stable.  It often happens that people forget
about stable entirely, so I'm asking if this is the case.  Not this time.

> Suggestion from side: let's leave them on master for a while, just to be sure
> they won't break anything. If not, I'll get back to you at a later point for
> you to cherry-pick only two of these patches; exactly the two hardening ones
> (patches 1 and 6, the rest are tests only).

It often gets lost this way, even in my inbox :)  But I definitely see the point.
I'm keeping this thread in my qemu-stable folder for the next stable series
(current is to be frozen at Dec-26 already).

Thank you!

/mjt

