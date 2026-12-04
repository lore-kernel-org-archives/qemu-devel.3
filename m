Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2946606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=mND/T3xM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZRso-0004MH-TY; Fri, 04 Dec 2026 06:55:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xZRsn-0004Lz-0a
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:55:21 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xZRsk-0003N3-Vq
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:55:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796385303; bh=DL3xICopuYEn0VIKzevIGYvOUAuHAo9+W9dd53yXp5E=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=mND/T3xMqXjo3oDrEir6sF2ndhhaBfUWmfnlXQx5OD5kwcjyIj6ewV7VQUSDQZYbF
 1ldUseCT19aZ1jQnX9Hd4f8xV/jwZ0K9ge/qXdS7jLTKKNjujNOEMx/G/usxOY18oW
 U8WUO21wJVrc39oR+3e4xcx9t77+INwdmh3VfIlQ=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 33E49200C7;
 Fri, 04 Dec 2026 12:55:03 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id C1C5521E6A04; Fri, 04 Dec 2026 12:55:09 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Oscar Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org,  Paolo Bonzini <pbonzini@redhat.com>,  Peter Xu
 <peterx@redhat.com>,  Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Subject: Re: [PATCH] system/memory: Convert MemoryRegion properties to class
 properties
In-Reply-To: <20261204-memory-class-props-v1-1-a58840aa9cd6@gmail.com> ("Oscar
 Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero"'s message of "Fri, 04 Dec 2026
 10:47:41 +0000")
References: <20261204-memory-class-props-v1-1-a58840aa9cd6@gmail.com>
Date: Fri, 04 Dec 2026 12:55:09 +0100
Message-ID: <87fqwd6z1e.fsf@pond.sub.org>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Does this clash with

    From: Markus Armbruster <armbru@redhat.com>
    Subject: [PATCH 0/7] backends/hostmem: Make QOM types and properties unconditional
    To: qemu-devel@nongnu.org
    Date: Wed, 11 Nov 2026 13:23:35 +0100
    Message-ID: <20261111122342.634370-1-armbru@redhat.com>

?

