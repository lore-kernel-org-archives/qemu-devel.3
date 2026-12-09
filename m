Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C64606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=o9rs+fWm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbIHw-0002FA-GU; Wed, 09 Dec 2026 09:04:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xbIHo-0002E9-Ox
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:04:52 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xbIHn-0004lQ-19
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:04:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=U/cFWnI6eaAzz1CYvM+xciajHUxD1Ui4ftJ+LH097eY=; b=o9rs+fWmv4M6bW9ZgDP/wzvJBg
 BOaImMejj9pqWHYaChanLjfbvNhjnx5fiuZ2e3sGKuZF+hj2iv5tIkUtNencLAW2WWVN/MsCGf6+M
 wZiTRuvmACUrzQCaoxOCm8npq7/+Z/lwCw8MTYBUwQyOjFyYIjLPn28JaNzghLSJZYdJ8hQE0pJSl
 aoAC0A/nc0ie4iOXGpmwtED7hXDq/UXOHCfPKNW0pRmgAX1u0plwGF9S6Cir8T++y0uzv0nBZ2sza
 esz++F4OjUEDOqWFunLzf0N+IXhpMRtOLx2ozR0xaBxFcGqdjT93is9vH/p0bitir8TnZGf/eckpl
 o1mFpJ5XcQSaVyrRFVUi9G6jbhnrA1eW6l0eHS8fusgoCj6TJ3NEqKFBaR8A8qkiKz5lUvO0JhRAu
 1qcFJdEi73yGcPfBR6jEoRvGThlixeVor82erOKmVPB5OxdWjyFoLW9ehyrogJEWhx81r3Xv6q0dM
 FhVWdxNRnVNl0YBauR+Xx9hduvwghTrtHjWjLU0F3NTRuSJs2uufhxZdiQo//CnxuRJczDPeL9vyn
 Sq0aZ/1XbLzJGUflgD912BkTZT4bAcepmLjceJNqsa3ap4/IMSmzIZWUqKxnOFPS0ql5RMzzHG8Jc
 Bu+dbbYQcXHxAoqN7LvAmAConGXHCEWDb06zvzrB0=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>
Subject: Re: [PATCH] hw/9pfs: reduce contention in v9fs_co_open2()
Date: Wed, 09 Dec 2026 15:04:44 +0100
Message-ID: <2502205.NG923GbCHz@weasel>
In-Reply-To: <E1xVn7M-00000000CTc-1YBF@kylie.crudebyte.com>
References: <E1xVn7M-00000000CTc-1YBF@kylie.crudebyte.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, 24 November 2026 10:43:40 CET Christian Schoenebeck wrote:
> Optimize CVE-2026-93834 fix fe9e30899ff, which used a conservative
> approach by holding an exclusive write-lock throughout the entire
> execution time of the dispatched background worker thread, which
> has the negative consequence though that it stalls every other
> path-based fs operation as long as the background worker thread is
> still running.
> 
> The worker block only needs to read the FID path. Exclusive write
> access is required for path mutation only. The CVE fix however already
> moved the path mutation out of the worker block. So a read-lock is
> actually sufficient for the worker block.
> 
> The reason why the original fix still used a single, atomic
> write-lock though, was to rule out a small lock-free window when
> unlocking and relocking.
> 
> This patch circumvents this potential unlocked window problem by
> upgrading the read-lock via qemu_co_rwlock_upgrade() directly to
> a write lock, i.e. without a re-acquire lock gap. So still no other
> concurrent request could mutate the path in between.
> 
> Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
> ---

Queued on 9p.next:
https://github.com/cschoenebeck/qemu/commits/9p.next

Thanks!

/Christian



