Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC54606A330
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:20:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb5Pj-0001u4-Ve; Tue, 08 Dec 2026 19:20:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xb5Pi-0001s0-55; Tue, 08 Dec 2026 19:20:06 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xb5Pe-0007uH-CL; Tue, 08 Dec 2026 19:20:05 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 4947FC92FC; Wed,  9 Dec 2026 09:19:57 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Chinmay Rath <rathc@linux.ibm.com>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Aniket Sahu <asahu1x@linux.ibm.com>, ritesh.list@gmail.com,
 Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] hw/ppc/spapr: Implement H_CLEAR_MOD and H_CLEAR_REF for
 TCG
Date: Wed, 09 Dec 2026 09:19:35 +0900
Message-ID: <1796775575.46937.1.hclear-reply@snowrabbit.org>
In-Reply-To: <0b48a3e8-adbc-4ea8-8180-d8abd33d2562@linux.ibm.com>
References: <179506024552.1941.3792670534300160146@snowrabbit.org>
 <0b48a3e8-adbc-4ea8-8180-d8abd33d2562@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=182.48.54.220;
 envelope-from=zakinko@snowrabbit.org; helo=bambi.snowrabbit.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chinmay,

Thank you for the review.

On Wed, 2 Dec 2026 19:25:58 +0530, Chinmay Rath wrote:
> I might be wrong here, but do we need to use the same
> invalidate-flush-rewrite sequence here as H_CLEAR_MOD, since rewriting
> both doublewords from a stale r can overwrite a C bit set concurrently
> by another vCPU? The ISA sequence stores just the R byte, which avoids
> that.

Thanks for catching this.  spapr_hpte_set_c() stores just the one byte,
so a C set between my read and my store would have been written back
clear.  I cited the ISA sequence and then did not follow it.

For v2 I store only the byte R is in, as the ISA sequence does.  That
looked better to me than invalidating first: the entry stays valid, and
r is read before the invalidation either way.

The byte store on its own would not set HPTE64_V_HPTE_DIRTY, so v2 sets
it afterwards, as the other hcalls in the file do when they change an
entry.

> I think a comment stating ZeroOnTarget is ignored would be nice.

Added.

> I'm okay with the hcalls sharing a single routine but I wonder if
> individual different routines would be cleaner.
> Opinion, Amit ?

I have split it into h_clear_mod() and h_clear_ref() in v2.  With the
change above the two no longer share anything past the checks at the
top, and the other hcalls in the file have a routine each.

I will send v2 as a new thread.

Regards,
Showta

