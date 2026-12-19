Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBCF606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 16:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=JPCK8NfA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xexjc-0006w1-5X; Sat, 19 Dec 2026 11:56:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xexjT-0006vJ-Nu
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 11:56:31 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xexjQ-0005Sr-EL
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 11:56:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=fqas6X0inHgjwOblTfyF5ZdgcbdA2e8aouqDGMBEiRs=; b=JPCK8NfAWy3zxuSzxZHnA5SCd0
 Mt3IvjVHKubrsQQZykfUMskEpSAS8WvqzzF0yi4BxPyBpJvvwlJuEhYjIlDhgdDKnKs3WeVTjv8SN
 6Ivi2gqtDxCqVwxKh4mh4R8VIKuLMDrxwVOoZ6RDRNqD+GUdBFu0YkGyrgHy4HTdOOOKRknAAJ+Dt
 /1p3/dqEaKz7QltBgrUrfVzKPSxShMXqnuxVLh8JsSQ3v8r2TVAXiP2DDoWn4BK44ceVdPrPRfPz8
 YwlA4nj8LkVIlYOy0mVa8v6LE6XzV+mGxtD3odSTfhqeOuup6+OnxIvn295LBBki+0byrWXlIREwp
 K7qaEdPxQ5eeDZYRfDm45Q46iq16X2q7qVWzZfNx5ulpe4tSwEys+VnFZZXB0MbX/ST33bDGDhZPT
 hsu5gJQJv1D3E944BHf5QS1YrnWelocmWNeTrJr8DxRNdt1wKzIWXPvpeVveKdKC03cxZSZNEhpTE
 BjYPx7g+mFQD5S5hg+wyrC7VRC6kbhbYmsBQ7YcuoVSc5tjQLXtjeS3GR34mLxlnGJ/E7MP78Pykt
 tmVH2Cn1mlU1iJCskZ8jCzKkPqPCeDbNumH/6bjuwqeztmM+5fuEO2TsVe8YiuW1CsBqk0QNkBaSs
 /J5epSrfLpTNvUysgmSglusfQZERMi3FJeQOS4qX8=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org, Fabiano Rosas <farosas@suse.de>
Cc: Greg Kurz <groug@kaod.org>, Peter Maydell <peter.maydell@linaro.org>
Subject: Re: [PULL 5/8] tests/unit: add test-9p-internals.c
Date: Sat, 19 Dec 2026 17:56:23 +0100
Message-ID: <6056095.DvuYhMxLoT@weasel>
In-Reply-To: <87v74qthus.fsf@suse.de>
References: <cover.1797505880.git.qemu_oss@crudebyte.com>
 <02ef1ea11190bfae520dadee686f5b9f9eb36c31.1797505880.git.qemu_oss@crudebyte.com>
 <87v74qthus.fsf@suse.de>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, 18 December 2026 22:10:51 CET Fabiano Rosas wrote:
> Christian Schoenebeck <qemu_oss@crudebyte.com> writes:
> > Add a new 9pfs test-suite that tests 9pfs server-internal
> > functions, i.e. by calling these server internal functions directly.
> > 
> > This first patch tests the server internal local_open_nofollow()
> > function of the 9p local backend, specifically that it would abort
> > the QEMU process upon illegal FID paths being fed to it.
> 
> Indeed. 'make check' now gives me 10 coredumps per run. A bit
> unsustainable.

Right, that is unpleasant. :)

I'll prepare a patch that calls setrlimit(RLIMIT_CORE, ...) for those tests 
expected to abort().

/Christian



