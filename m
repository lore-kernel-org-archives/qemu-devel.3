Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C043D606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=LpvRe8N+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYHF-0004Ze-9o; Fri, 18 Dec 2026 08:45:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeYH7-0004YQ-Ns; Fri, 18 Dec 2026 08:45:37 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeYH2-00004z-Iz; Fri, 18 Dec 2026 08:45:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797601525; bh=b3qP9K+u2ZDefFslyIWS8if8gd6uW0smm/YZRQPixd4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=LpvRe8N+KLmyg7qr3ZwB/JudtLBaIUg8hXm81e+qxIjiJvGAyhNl57IakmteLuWcX
 ogb6TF/X8HOuduZt6qGMlrmXNrjsbkSY7CgZb6I6N2jM/80pXrJUDkfY3NtuX+G+8d
 mrzSNVZMHH3BMfJ4sY18H6pRZHBA7RNeXQiHIKPyK13Ga+HXNCBRqXZI5czZM3qbOI
 2g2rSPne6ZtcTho6AooqtkSnoEJr5qswAj/CsYqpvGAQ7yDwlnt0j//QT1R61Sz/dj
 QC+dUMUwOPnq72kfVZjexsFTVI/cVe0qJbsh3C45RVeSK9d6hzGSXsS+xuXWvpU/qE
 Fwsig6goixI2g==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 4B5DC1F1616;
 Fri, 18 Dec 2026 16:45:25 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 3B77747C72A;
 Fri, 18 Dec 2026 16:45:25 +0300 (MSK)
Message-ID: <60e1280d-d65b-45ef-bda6-6752327a1085@tls.msk.ru>
Date: Fri, 18 Dec 2026 16:45:25 +0300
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
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <cover.1795447869.git.qemu_oss@crudebyte.com>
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

On 11/23/26 18:31, Christian Schoenebeck wrote:
> CVE-2026-93834 (fixed by fe9e30899ff) allowed guests to escape from
> 9p server's export root. Due to that severe impact, it is therefore
> worth hardening the 9p server at relevant, affected code locations.
> 
> Core patches of this series are the following 2 patches:
> 
>   - Patch 1 hardens local_open_nofollow(), the most vulnerable place in 9p
>     server for this, as this function does the actual element-wise path walk
>     and openat() calls. Key change of this patch is to longer trust the passed
>     path. The path is instead copied right at the beginning of the function to
>     retain an immutable string so that nobody could pull the rug under our feet
>     while we are then validating the path string upon that immutable path
>     string, and the function would now abort QEMU process on any illegal path,
>     not expected at this point, as it means server state is already corrupted.
> 
>   - Patch 6 adds a sanity check exactly at those locations in the 9p local
>     backend, where a manipulated path would manifest into real filesystem
>     action. This new sanity check verifies the V9fsPath object, and again aborts
>     the QEMU process loudly in this case, for the same reason described above.
>     
> Furthermore this series adds a new 9p test suite tests/unit/test-9p-internals.c,
> which checks expected behaviour of specific 9p server internal functions.
> 
> Christian Schoenebeck (7):
>    hw/9pfs: local_open_nofollow(): abort on illegal FID path components
>    hw/9pfs: move struct LocalData into 9p-local.h
>    meson: move 9pfs-util selection to toplevel meson file
>    tests/unit: add forktest.h, a forked-child run-and-verify helper
>    tests/unit: add test-9p-internals.c
>    hw/9pfs: local: abort on corrupt V9fsPath objects
>    tests/9p-internals: test 9p's local_path_sanity_check() function

Should this patchset, or some subset thereof, be picked up for the
stable qemu series?

fe9e30899ff (CVE-2026-93834 fix) were picked up for 10.0.x and
11.1.x series.

To me it feels like it should, but I'm not sure if it should be
whole patchset or a subset.

Thanks,

/mjt

