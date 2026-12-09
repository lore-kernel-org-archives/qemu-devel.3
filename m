Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E867F606A335
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=HfLUGkAl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbIGN-0001mE-O0; Wed, 09 Dec 2026 09:03:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xbIGL-0001lU-Cv
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:03:18 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xbIGJ-0002kd-OA
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:03:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=aI/kdCvQYitMA2Vp+Pt3H8l5Cuf9sVq4tmDTijpN9Ic=; b=HfLUGkAl+jIiNRwNJ8lZ3tNi8Y
 miYxMSW7WB5ILUMd0zFmqQi7lLYJKfuzIpfshaGv0COuyi+mcPKn4BMQFWoyDY1TVGHntYuHDDqac
 /Z/Msbo3eExCO8iEyj3j1EgNUJBpXUTcJkY3aGDVeSyszFvnCRQBR51hsJhQxEk3xSZUZpIQLWmgK
 dF6PlbEJUBKEt8z2XKGDMfWyh0qYemDfy5jgCkPCQvB6ldoJdS3pWPu9VnefymqP7GIqIwoS3rNCJ
 KaB6ZshjbRwsqHDPNtt5EFrVChHdqGmLwBxx6zJTKg7MfwYdVveawUALDoQE/elSP1UMuSAI1zf4y
 lA1lrGrnpB+zGes7Oh8wLO6QU/4hvLUQuJjDAvjXWQj7tyym/F/dSgIl6R+iG6oI+0/IDcd2Et/32
 BsrCyk4ceSV4tvjMpUEEIFRaKXsVE6lAXxG/fE4CFRQP32q6MuuE9CQ0igqIWtG+bPHk/WgO4Dubk
 hiwHvbtehNsyAFrs3JM6jfk6ClalCtQwrP9iS3+USFVo195BuFYvK/jnIjif27M82rMCS9IXpNqWo
 1mi/W5Dlqb50Vv+SXrDvONBC4huybx1sSE2UpkQEWO06+SrejVUfeEBWhCGEd8DHFn7srBOH+GFu4
 XBtlbnn8HVOFxWgwI23HckiJYrjODMLMguWHpJqbQ=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?B?TWFyYy1BbmRyw4PCqQ==?= Lureau <marcandre.lureau@redhat.com>,
 Daniel =?UTF-8?B?UC4gQmVycmFuZ8ODwqk=?= <berrange@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: Re: [PATCH 0/7] 9pfs: hardening against export root escape
 (CVE-2026-93834)
Date: Wed, 09 Dec 2026 15:03:12 +0100
Message-ID: <119791476.nniJfEyVGO@weasel>
In-Reply-To: <cover.1795447869.git.qemu_oss@crudebyte.com>
References: <cover.1795447869.git.qemu_oss@crudebyte.com>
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

On Monday, 23 November 2026 16:31:09 CET Christian Schoenebeck wrote:
> CVE-2026-93834 (fixed by fe9e30899ff) allowed guests to escape from
> 9p server's export root. Due to that severe impact, it is therefore
> worth hardening the 9p server at relevant, affected code locations.
> 
> Core patches of this series are the following 2 patches:
> 
>  - Patch 1 hardens local_open_nofollow(), the most vulnerable place in 9p
>    server for this, as this function does the actual element-wise path walk
>    and openat() calls. Key change of this patch is to longer trust the
> passed path. The path is instead copied right at the beginning of the
> function to retain an immutable string so that nobody could pull the rug
> under our feet while we are then validating the path string upon that
> immutable path string, and the function would now abort QEMU process on any
> illegal path, not expected at this point, as it means server state is
> already corrupted.
> 
>  - Patch 6 adds a sanity check exactly at those locations in the 9p local
>    backend, where a manipulated path would manifest into real filesystem
>    action. This new sanity check verifies the V9fsPath object, and again
> aborts the QEMU process loudly in this case, for the same reason described
> above.
> 
> Furthermore this series adds a new 9p test suite
> tests/unit/test-9p-internals.c, which checks expected behaviour of specific
> 9p server internal functions.

Queued on 9p.next:
https://github.com/cschoenebeck/qemu/commits/9p.next

Thanks!

/Christian



