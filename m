Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5A1606A327
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:07:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbM44-0007j6-67; Wed, 09 Dec 2026 13:06:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xbM42-0007il-Ea; Wed, 09 Dec 2026 13:06:50 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xbM3z-0004JC-NE; Wed, 09 Dec 2026 13:06:50 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id CA839C92FC; Thu, 10 Dec 2026 03:06:43 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Amit Machhiwal <amachhiw@linux.ibm.com>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] hw/ppc/spapr: Match the CAS PVR list terminator as PAPR
 requires
Date: Thu, 10 Dec 2026 01:57:26 +0900
Message-ID: <1796835446.1.cas-reply@snowrabbit.org>
In-Reply-To: <20261127192345.1ecfb670-3c-amachhiw@linux.ibm.com>
References: <20261028194120.C7B72C9296@bambi.snowrabbit.org>
 <20261127192345.1ecfb670-3c-amachhiw@linux.ibm.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Amit,

Thank you for reproducing it, and for the careful review.

On Fri, 27 Nov 2026 22:07:47 +0530, Amit Machhiwal wrote:
> Nit: the "/* Terminator record */" comment is less informative in its new place.

I have used your wording in v2.

> 1. Side note, not a request: [...] 0xFF000000 0x0FFFFFFF is also compared now,
>    but it still has no effect

Thank you for pointing it out.  I have left it alone in v2.

> 2. Commit message wording: the message says "NetBSD's ofwboot", but the one that
>    makes this call is from your ppc64-pseries port and is in no NetBSD release [...]

Thanks, that was misleading.  v2 now says "an out-of-tree NetBSD
pseries port" and explains that CAS returns H_HARDWARE before the
option vectors are parsed, so the XIVE request in vector 5 is ignored
and the guest stays on XICS.

> 3. A question about your port, not about this patch: ofw_cas_vec[] lists only
>    real PVRs and no logical one [...] Is raw-only intended?

It was not intended.  I had not seen that vector 1 does not select a
compat mode.  The port's ofwboot now lists the logical PVRs for 3.10,
3.00 and 2.07 before the terminator:

  https://github.com/zakinko/NetBSD-src/commit/09066ba734bfb063b02bab71ca5f4e15f2d7af88

With 3.00 and 2.07 alone, a Power10 guest went to 3.00 compat mode,
because best_compat is used even when there is an explicit match, so
3.10 is there too.  With your patch applied, -cpu power10 and TCG:

  default:                     new=0xf000006, CAS succeeds, XIVE
  max-cpu-compat=power9:       new=0xf000005, CAS succeeds, XIVE
  max-cpu-compat=power9, previous ofwboot without logical PVRs:
                               "Couldn't negotiate a suitable PVR
                               during CAS", as you saw

Each run stops at the root device prompt; I have not run a compat
mode further than that.

I will send v2 as a new thread, with your tags.

Regards,
Showta

