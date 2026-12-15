Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E17F606A321
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=CERI5/E/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdOG9-0008JM-Mr; Tue, 15 Dec 2026 03:51:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xdOG6-0008Hy-95
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:51:42 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xdOG4-00044C-6Z
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:51:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797324677; bh=1BtYcfjOeRjaIRZ4si7TDCAUUA0eLewS2qm0s/2P7j4=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=CERI5/E/SvgTf1EW3kuKTkmEDDxLl3urq93CAWcisPHWJYTp5dPrKPdUHkB3K37Nu
 2WpF8fJ5QhSvF2iwbZ5OBs7C5W7Z5ryw+fvLjSUHDGyCFcMi4cXiGHH65iAVX5HgaS
 C7oOeRXbsBXoQ8hz7cZ/tGqrVvXuAwtZveCg+5z0=
Received: from blackfin.pond.sub.org (p4fd04b0d.dip0.t-ipconnect.de
 [79.208.75.13])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 72E5121528;
 Tue, 15 Dec 2026 09:51:17 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 8EABC21E6A04; Tue, 15 Dec 2026 09:51:33 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Elizabeth Ashurov <eashurov@redhat.com>
Cc: qemu-devel@nongnu.org,  kkostiuk@redhat.com,  michael.roth@amd.com,
 dholler@redhat.com,  fdeutsch@redhat.com,  yvugenfi@redhat.com,
 kramdoss@redhat.com,  fmatousc@redhat.com
Subject: Re: [PATCH v7 0/2] Add Windows driver information commands
In-Reply-To: <20261215084331.3382101-1-eashurov@redhat.com> (Elizabeth
 Ashurov's message of "Tue, 15 Dec 2026 10:43:29 +0200")
References: <20261215084331.3382101-1-eashurov@redhat.com>
Date: Tue, 15 Dec 2026 09:51:33 +0100
Message-ID: <87cxr30vvu.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2a01:4f8:13b:3ad0:1::3;
 envelope-from=armbru@pond.sub.org; helo=oxygen.pond.sub.org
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Elizabeth Ashurov <eashurov@redhat.com> writes:

> - guest-get-driver-packages: List out-of-box driver packages from
>   the Windows Driver Store using DISM.
> - guest-get-driver-services: List registered driver services from
>   the Service Control Manager, including status and optional
>   driver binary metadata.

Series QAPI schema
Acked-by: Markus Armbruster <armbru@redhat.com>

