Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128D7606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n15fu+RI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYv9z-0000cS-Pe; Wed, 02 Dec 2026 19:58:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>) id 1xYv9x-0000bs-QW
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:58:53 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>) id 1xYv9w-0001gE-60
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:58:53 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C8CF861126;
 Thu,  3 Dec 2026 00:58:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C95371F00893;
 Thu,  3 Dec 2026 00:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796259529;
 bh=+WRb14fOIaidQoPaZ/pHXIzOS1pKpVJL/6lhNGX0ZbY=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=n15fu+RI7TO6r+pvjV0ix4ZMHgQ0NaNBK+MMIaWqZJr6h2nLqe4Cij3CY7CP+/S6J
 HnpfIK2BbV8dpw597jdk6sIMfg/Vk5GHKZsbX/o+BjdxYjqOt84KiXVmni6dNaeOyJ
 +/Mhk/ur1wDs2Q1BPFcBb4HdpuJ4I4AG68bwx1zn0Nbxh1KY5gEQKkhsze9/WFBHQs
 KGXeLoRBB5r3AWLLpQuj53TP7PhZKnl1oHK+I6lCP/kQWfpVyVJPfiUDUp0l86oLWe
 fxQnNNVas48QKIRYsLZhD8NOuYJIgxd7ROraS1sS5ut/YYhXFCjrOAAvgHMyTXpJMv
 fOQHQeEsXFHxA==
Date: Thu, 3 Dec 2026 00:58:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Anisa Su <anisa.su887@gmail.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, mst@redhat.com,
 junjie.cao@linux.dev, qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 2/4] hw/cxl: Fix CEL command effect bit positions
Message-ID: <20261203005844.75b085ee@jic23-hlaptop>
In-Reply-To: <aw9NvUlRNIfs21rM@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
 <20261130154517.3480390-3-dave@stgolabs.net>
 <aw9NvUlRNIfs21rM@cxlqual>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=jic23@kernel.org;
 helo=tor.source.kernel.org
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 07:44:13 +0900
Anisa Su <anisa.su887@gmail.com> wrote:

> On Mon, Nov 30, 2026 at 07:45:15AM -0800, Davidlohr Bueso wrote:
> > The command effects from bit 7 onwards are off by one, and one of them
> > is there twice. Per CXL r4.0 Table 8-254 (CEL Entry Structure), bit 7
> > is Secondary Mailbox Supported, bit 8 Request Abort Background
> > Operation Supported, bit 9 CEL[11:10] Valid, and bits 10 and 11 the
> > configuration changes after a Conventional and after a CXL Reset.
> > 
> > As a result every abortable background command advertised Secondary
> > Mailbox Supported instead, so software could not find out that Request
> > Abort Background Operation applies to it, and the FM DCD commands set
> > the reserved bit 12.
> > 
> > Fixes: 98cbac128f1c ("hw/cxl: Support aborting background commands")
> > Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
> > Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>  
> 
> Thanks for fixing.
> Reviewed-by: Anisa Su <anisa.su@samsung.com>

FWIW I've been messing with a large LLM test harness and I told it
to poke the CEL.  Found this one and then verified your patch fixed it.

So
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The testing found a bunch more bugs but not in this area of the code.
I'll post fixes in next few days for those.


> > ---
> >  include/hw/cxl/cxl_mailbox.h | 11 +++++------
> >  1 file changed, 5 insertions(+), 6 deletions(-)
> > 
> > diff --git a/include/hw/cxl/cxl_mailbox.h b/include/hw/cxl/cxl_mailbox.h
> > index a05d7cb5b7d1..752758219792 100644
> > --- a/include/hw/cxl/cxl_mailbox.h
> > +++ b/include/hw/cxl/cxl_mailbox.h
> > @@ -15,11 +15,10 @@
> >  #define CXL_MBOX_IMMEDIATE_LOG_CHANGE (1 << 4)
> >  #define CXL_MBOX_SECURITY_STATE_CHANGE (1 << 5)
> >  #define CXL_MBOX_BACKGROUND_OPERATION (1 << 6)
> > -#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 7)
> > -#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 8)
> > -#define CXL_MBOX_REQUEST_ABORT_BACKGROUND_OP_SUPPORTED (1 << 9)
> > -#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 10)
> > -#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 11)
> > -#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 12)
> > +#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 7)
> > +#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 8)
> > +#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 9)
> > +#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 10)
> > +#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 11)
> >  
> >  #endif
> > -- 
> > 2.39.5
> >   
> 


