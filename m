Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9BA606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=cRt05P4v;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=osdev.it header.i=@osdev.it header.a=rsa-sha256 header.s=purelymail3 header.b=BkqFIxEq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=MPRH7bey
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:In-Reply-To:MIME-Version:References:Subject:To:
	Date; bh=Z9lJIp0eGEVOGsEybPrdL5sj+wgEUX7Db7yNdNjErss=; b=cRt05P4vKfJYCzPr4rUc
	Sv9jlnSY+RXWhmI1Tmt7MnBGXQAKw17qLQwXOk5JI2g8P1tkImd7dwRaDhT7+sq1egahZJmKynKfC
	z3LHXamaoYS6p3jjPHmL8s4b9xKDJ3+c0f1T3e40OG/OhhwQOGGB3i5h9134pu1mxAELSn4Qlm4um
	DL+M1ct9tSkPG206eJJ7WBqffVPALGqqAFSDZQ00QPcbmcxQTUv231KUYrU3WBszDuevIRDP5f8/M
	mQN8WSkBw/Rff35WYlNuSPAL98PpM8Hu+u7fvGqYmGMtpr9YAM0oU9NZCkrM3CzrXnsuWJ/X6WGry
	EQQdqs2jnYip8w==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xflmf-0000Ps-Ve; Mon, 21 Dec 2026 17:23:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@osdev.it>) id 1xflmd-0000PT-V9
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:23:08 -0500
Received: from sendmail.purelymail.com ([34.202.193.197])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@osdev.it>) id 1xflmc-00076T-2x
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:23:07 -0500
DKIM-Signature: a=rsa-sha256;
 b=BkqFIxEqjXartUxVmOxl6LsJGFP9icePUhDvcidOUfhyLDamjHlylAB+A0AenSbhTo42TwrlhYhY5RrSWEVAiAecges82DKWTxY2VE48lfhAiUfc3bB0kRKBTnAMnlsJ9hRcXD6iVO6vBb3muM+oUhF2C1ommLpac2Tg5VlnSujaeWItByp6GTjm9ELNn9Bw9nsHkQ73U0MDbHLZqwHUaElV0TQ6PySRcaBuBuqWwZnahQw3yTvJ78h654e6ZzasM2669C7CR4XisrNw3QmRYOvTgqhEkCbIo9LpFYr4teV22c2RmyKOkIU7PyHll1v8pJrUJsnGCHwjMxdsRYWAuA==;
 s=purelymail3; d=osdev.it; v=1;
 bh=n7Ru90PljR8RomcUJCCeuDLtXoKaKVhzuchNs5OHshU=;
 h=Received:Date:From:To:Subject:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=MPRH7beyAV4d8+0+2oPKYRfxXN1IeF0quOfrVKs8CFuTqC9TbeizMFlBsc6JiLVoZT7TTW3n86mLTULDMP/rJ7E5XOiNE/oJTNW/6S3wBLNNa9EwdOKvE+XrdUYxVxStGIEB7IQ8O/WnyTkgrzPiomvweWJ9qs8KBXO6fThH+mCjF1xYkN2aEowYtXnnpKy0n3YnOAbeDMww2ZgaWVyPftXmmTOIOJfgrM/zIxrtug7Xk3Zs33T8ZXLKk10gk32cIsJuMqB55Hnjuoq59A14A8Zfvo40dM6tAanP8Hf12G8QbkbIW1Dk2UEa1Fd2B4mLfGhP6OJvRtuoiJBeIR2Rvg==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=n7Ru90PljR8RomcUJCCeuDLtXoKaKVhzuchNs5OHshU=;
 h=Feedback-ID:Received:Date:From:To:Subject:Message-ID; 
Feedback-ID: 1915243:72369:null:purelymail
X-Pm-Original-To: qemu-devel@nongnu.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1418855312; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 21 Dec 2026 22:23:00 +0000 (UTC)
Date: Mon, 21 Dec 2026 23:22:57 +0100
To: Luigi Leonardi <leonardi@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Gerd Hoffmann <kraxel@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>, 
 Ani Sinha <anisinha@redhat.com>
Subject: Re: [PATCH 1/2] igvm: free header data buffers in
 qigvm_page_attrs_equal()
Message-ID: <aymmVNpN2cmxHXMh@sgarzare-osdev>
References: <20261221-igvm_leaks-v1-0-8602fee567ad@redhat.com>
 <20261221-igvm_leaks-v1-1-8602fee567ad@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261221-igvm_leaks-v1-1-8602fee567ad@redhat.com>
Received-SPF: pass client-ip=34.202.193.197; envelope-from=sgarzare@osdev.it;
 helo=sendmail.purelymail.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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
Reply-to:  Stefano Garzarella <sgarzare@osdev.it>
From:  Stefano Garzarella via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:41:33PM +0100, Luigi Leonardi wrote:
>qigvm_page_attrs_equal() calls igvm_get_header_data() which allocates a
>buffer. According to the libigvm documentation, the buffer is valid until
>it is freed by the caller or by igvm_free() when the VM is destroyed. Since
>this buffer is not used anymore after the comparison, we can free it early.
>
>Add a igvm_free_buffer() call when the buffers are available.
>
>Fixes: c1d466d267cf ("backends/igvm: Add IGVM loader and configuration")
>Signed-off-by: Luigi Leonardi <leonardi@redhat.com>
>---
> backends/igvm.c | 14 +++++++++++---
> 1 file changed, 11 insertions(+), 3 deletions(-)
>
>diff --git a/backends/igvm.c b/backends/igvm.c
>index 4dd89282e5..8796881e9a 100644
>--- a/backends/igvm.c
>+++ b/backends/igvm.c
>@@ -347,6 +347,7 @@ static bool qigvm_page_attrs_equal(IgvmHandle igvm, unsigned header_index,
>                                    const IGVM_VHS_PAGE_DATA *page_2)
> {
>     IgvmHandle data_handle1, data_handle2;
>+    bool data_mismatch;
>
>     /*
>      * If one page has data and the other doesn't then this results in different
>@@ -356,9 +357,16 @@ static bool qigvm_page_attrs_equal(IgvmHandle igvm, unsigned header_index,
>                                         header_index - 1);
>     data_handle2 =
>         igvm_get_header_data(igvm, IGVM_HEADER_SECTION_DIRECTIVE, header_index);
>-    if ((data_handle1 == IGVMAPI_NO_DATA ||
>-         data_handle2 == IGVMAPI_NO_DATA) &&
>-         data_handle1 != data_handle2) {
>+    data_mismatch = (data_handle1 == IGVMAPI_NO_DATA ||
>+                     data_handle2 == IGVMAPI_NO_DATA) &&
>+                    data_handle1 != data_handle2;
>+    if (data_handle1 >= 0) {
>+        igvm_free_buffer(igvm, data_handle1);

 From igvm.h:

   /**
    * Frees a buffer.
    *
    * If either handle is invalid then the function has no effect.
    */
   void igvm_free_buffer(IgvmHandle igvm_handle, IgvmHandle buffer_handle);


So why not calling igvm_free_buffer() in any case?

Thanks,
Stefano

>+    }
>+    if (data_handle2 >= 0) {
>+        igvm_free_buffer(igvm, data_handle2);
>+    }
>+    if (data_mismatch) {
>         return false;
>     }
>     return ((*(const uint32_t *)&page_1->flags ==
>
>-- 
>2.56.1
>
>

