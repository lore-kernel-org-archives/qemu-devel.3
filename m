Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83FD606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=h1XZSKjb;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=osdev.it header.i=@osdev.it header.a=rsa-sha256 header.s=purelymail3 header.b=PZR6nXWt;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=aKfeIwJH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:In-Reply-To:MIME-Version:References:Subject:To:
	Date; bh=Zj276fjXGZ3DjoFI3+O+v2pV5zkjcYA5AuuzMnTSs5o=; b=h1XZSKjb27yU3AcCIBsj
	JhitpUFRPqU33BB9Inpw3YD/YvQQUVkBO8K3rklpoo9UYnGU/G//MzZH7Vs78TZZjVvI1vtpLPbav
	XepbM3IeW4BBkro3ClaxhIz4D9G6Ldpth0FTcPkE8ialr76AtXaAvfQoKQjYrIB/EpZ4JkSBoB4KM
	0TjZPoTZu+floHdDon7QsY22F54xXTUrba9EQTZT9IYFPbQeOKL0Pafo69SEMgu6eBEbCPCukdc0G
	tJqmPFT+Yr9Xt5akgqerz6TvIRbuhYjdAl4qy/h335XUzP4gQtMX1plzKpYwKrjsvHU1rCdu3fhWi
	Czo7Du34/tuX9g==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xflo3-0000vJ-KV; Mon, 21 Dec 2026 17:24:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@osdev.it>) id 1xflnq-0000tr-Ds
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:24:23 -0500
Received: from sendmail.purelymail.com ([34.202.193.197])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@osdev.it>) id 1xflnn-0004uC-Ie
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:24:22 -0500
DKIM-Signature: a=rsa-sha256;
 b=PZR6nXWtj0gZKV5hlCCt04Y51X5SSZFxphBW0sXbSQvWSPcWme02nvC8IoOmdeDI7XYyun4HwL+dfL/QHo52aZJimB5H2PoOU12vM6vuJIOQjtkdCBzpmODh9+f0kuIgjmcKl11G+67lVCIqfEh7MZy3XuGF0T2+4kNm+2lJx7v8NqoUo56Rz81zodrtznyKCYfIJk/I/fS6D7h3+1ZINfHhSYXc5cgD9CAnqPR4qnilHVpOSNrA2DYybJDTF9lLGC9rAlTuEd2Gta2nTbrhJBgNJG9x+2GllTJ+EmbR+fiSsNRWEE1heKdd8wEP3uNiF9RbMdc+lUAONoCZ6T9uIw==;
 s=purelymail3; d=osdev.it; v=1;
 bh=Zj276fjXGZ3DjoFI3+O+v2pV5zkjcYA5AuuzMnTSs5o=;
 h=Received:Date:From:To:Subject:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=aKfeIwJHb0x9oy7qxX8fJd3eSIUB3IFDhAMyXuGnh20e/aAOGV4WMjFOr7F4eVPshvTq3wzZXQMlrhECZT9B6EfcmhV4M3rsrkhaHdK7INOqLQhQ9XGKKN/+P7PVEosC6G9pqnor5b4YHPPdhtFuxfF71llUCiNjh6ILkqU2lOS4mc8G7VdxW52T4UTMpK+Vi+aghVUwBrjnfVrgaXLLfnqAziAmACov9YmfUluwi+MkYp8wsROfz6vH0Fr2fuJD7vBGBpQmPQfZrH807ZNGoTh7/DjwLDGk8YzaqPvWKOdgWy+M6Lg3q/iKv1IEcxOpAYvmGHFIj0A0XxBGUoRKrQ==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=Zj276fjXGZ3DjoFI3+O+v2pV5zkjcYA5AuuzMnTSs5o=;
 h=Feedback-ID:Received:Date:From:To:Subject:Message-ID; 
Feedback-ID: 1915243:72369:null:purelymail
X-Pm-Original-To: qemu-devel@nongnu.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -554747989; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 21 Dec 2026 22:24:12 +0000 (UTC)
Date: Mon, 21 Dec 2026 23:24:10 +0100
To: Luigi Leonardi <leonardi@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Gerd Hoffmann <kraxel@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>, 
 Ani Sinha <anisinha@redhat.com>
Subject: Re: [PATCH 2/2] igvm: free buffer in error path
Message-ID: <aymmyZBAsfDM-Ib5@sgarzare-osdev>
References: <20261221-igvm_leaks-v1-0-8602fee567ad@redhat.com>
 <20261221-igvm_leaks-v1-2-8602fee567ad@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261221-igvm_leaks-v1-2-8602fee567ad@redhat.com>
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

On Mon, Dec 21, 2026 at 03:41:34PM +0100, Luigi Leonardi wrote:
>qigvm_process_mem_region() calls igvm_get_header_data() which allocates a
>buffer. According to the libigvm documentation, the buffer is valid until it
>is freed by the caller or by igvm_free() when the VM is destroyed.
>One error path is missing a free, therefore this buffer won't be freed
>until the VM is destroyed, causing a memory leak.
>
>Fixes: c1d466d267cf ("backends/igvm: Add IGVM loader and configuration")
>Signed-off-by: Luigi Leonardi <leonardi@redhat.com>
>---
> backends/igvm.c | 1 +
> 1 file changed, 1 insertion(+)

Reviewed-by: Stefano Garzarella <sgarzare@osdev.it>


