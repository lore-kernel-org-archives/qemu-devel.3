Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE6B606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 06:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=OTyu+tly
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbXG7-0000tw-Vb; Thu, 10 Dec 2026 01:04:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbXG6-0000t2-Bw; Thu, 10 Dec 2026 01:04:02 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbXG4-00066z-8A; Thu, 10 Dec 2026 01:04:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796882619; bh=q2TrMGGtrjm4wz8XcLh7ApWmYwUNFrUCSfkys1D2KME=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=OTyu+tlyolj+TgxcscAjglwZX+aTATfi6jnso6h+hyIwb1EwJ7GboJKI5ge/wo5NN
 QV0Ad/CxAS+80H6egduu66t1+JhKdhlTAjpALHFimmICXxgawiJabJxoiLAJMJC0+a
 dMXvOQM9wZIRZCULQ6Ui9LI1NpGqcJX37NIFY/CI=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 4CC1A1FF3A;
 Thu, 10 Dec 2026 07:03:38 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 5BD2C21E6A04; Thu, 10 Dec 2026 07:03:52 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: emmanuel.blot@free.fr,  clg@kaod.org,  jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com,  milesg@linux.ibm.com,  npiggin@gmail.com,
 adityag@linux.ibm.com,  harshpb@linux.ibm.com,  qemu-devel@nongnu.org,
 qemu-arm@nongnu.org,  qemu-ppc@nongnu.org
Subject: Re: [PATCH 00/27] pca95xx: merge PCA9554/PCA9536 devices
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com> (Mark
 Cave-Ayland's message of "Tue, 8 Dec 2026 16:59:57 +0000")
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Date: Thu, 10 Dec 2026 07:03:52 +0100
Message-ID: <8733s5isdz.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=94.130.129.15; envelope-from=armbru@pond.sub.org;
 helo=oxygen.pond.sub.org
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mark Cave-Ayland <mark.caveayland@nutanix.com> writes:

> As part of the recent QAPI schema work, Markus proposed a series at
> https://patchew.org/QEMU/20261106110440.3552588-1-armbru@redhat.com/
> which requires the introduction of a separate base class for the
> PCA9554/PCA9536 devices.
>
> Taking a closer look, it seems that in fact these devices can use the same
> common PCA955xClass and PCA955xState in hw/gpio/pca9552.c since these
> devices are all members of the same family.
>
> This series updates the implementation in hw/gpio/pca9552.c to allow support
> for PCA9554/PCA9536 devices with lower pin counts, and then trivially merges
> these devices into hw/gpio/pca95xx.c. Finally the state, class and filenames
> are updated to use a pca95xx prefix indicating wider device support within
> the file.
>
> The series passes "make check" along with a Gitlab CI run which was helped
> by previous authors adding a comprehensive set of qtests to cover the various
> bits of PCA95XX device functionality.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>

The general direction looks good to me.  Since you're already getting
competent review from Emmanuel, I leave it at

Acked-by: Markus Armbruster <armbru@redhat.com>

If your series is accepted, I'll look into rebasing mine on top.

Thank you!

