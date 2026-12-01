Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC83C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvz/gyVC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBjR-0003Lj-Fy; Mon, 30 Nov 2026 19:28:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sstabellini@kernel.org>)
 id 1xYBjH-0003Kt-Is
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:28:21 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sstabellini@kernel.org>)
 id 1xYBjF-0002ZL-VV
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:28:19 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B4EAB600CF;
 Tue,  1 Dec 2026 00:28:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859181F00893;
 Tue,  1 Dec 2026 00:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796084894;
 bh=XM9dBzmtv/iOF4jKEZnedaXLlQ2VkU0vFrL5yICEvVQ=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=Dvz/gyVCCwxdvOSjA7lY9+hoajfBJscpLwznhcjLbWBeIFWqRZqHSYVje4okdIDNt
 Hh3989DSYBlJcd1qXUubLM27om1ZlcuTS7N48UArvpym/8vko8wn4WnFSbLf7UvOkX
 wwCwM1UxlSS4mmMRNZGQ7qUFKOlAuSGlNuK3CyWFFiqn1kllmbnT26efy9mn6kzKXH
 z7E7TTvqZk/AAStN6A4ps3rrdX54mtP8oVeCOmNhXn8uRBTyMEG2hm0BNXVMUIBJ+j
 UD0rWYPJIWYR/kQeSUUq2HmHVeZ4kCzZkj3wWKj0MTIlVzP7yl1IZ9+PLDsH0IX4D/
 NXt7pt+4y6yHw==
Date: Mon, 30 Nov 2026 16:28:12 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Thomas Huth <thuth@redhat.com>
cc: QEMU Developers <qemu-devel@nongnu.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Anthony PERARD <anthony@xenproject.org>, 
 "Daniel P. Berrange" <berrange@redhat.com>, xen-devel@lists.xenproject.org
Subject: Re: Can xenfv-4.2 be removed nowadays?
In-Reply-To: <7b691889-f9a9-48bd-b671-af3f44cb97a7@redhat.com>
Message-ID: <9649c8f9-0eec-a812-85d6-f858f5ac11b8@kernel.org>
References: <7b691889-f9a9-48bd-b671-af3f44cb97a7@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Received-SPF: pass client-ip=172.105.4.254;
 envelope-from=sstabellini@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+xen-devel

On Fri, 27 Nov 2026, Thomas Huth wrote:
>  Hi!
> 
> As you might know, since a couple of releases, QEMU has the policy to treat
> all versioned machine types older than 6 years as obsolete and disables them
> automatically. The code then can be removed.
> 
> This week, I started looking into removing the code of the old pc-q35-4.2 and
> pc-i440fx-4.2 machine types - but I got stuck with the "xenfv-4.2" machine
> since this is still calling the pc_i440fx_machine_4_2_options() function.
> 
> Being a Xen ignorant, this was quite confusing for me: Why is there this old
> "xenfv-4.2" machine, but not a newer one? Is it still used, or could it be
> removed nowadays, too? Or if it could not get removed completely, could it get
> replaced by a newer variant or non-versioned machine type instead?

Upstream Xen (libxl) does not use versioned machine types: it always
passes "-machine xenfv". From that point of view, xenfv-4.2 as such
could be removed.

However, since the removal of xenfv-3.1, "xenfv" is an alias of
xenfv-4.2 (see 6ccf1e73fc). If we remove xenfv-4.2, "xenfv" goes away
with it and HVM guests started by libxl fail with:

  qemu-system-i386: unsupported machine type: "xenfv"

So xenfv-4.2 cannot simply be dropped, but we could turn it into a
non-versioned machine type. It would need to keep the current 4.2
properties so that live migration and save/restore of existing guests
keep working.


