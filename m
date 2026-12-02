Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666BC606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:07:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYdUO-0008F2-Tj; Wed, 02 Dec 2026 01:06:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xYdUM-0008EK-Fb; Wed, 02 Dec 2026 01:06:46 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xYdUK-0006O4-BM; Wed, 02 Dec 2026 01:06:46 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 39496C92FA; Wed,  2 Dec 2026 15:06:36 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Aniket Sahu <asahu1x@linux.ibm.com>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] hw/ppc/spapr: Implement H_CLEAR_MOD and H_CLEAR_REF for
 TCG
Date: Wed, 02 Dec 2026 15:06:24 +0900
Message-ID: <179619158403.72379.1693572332677698408@snowrabbit.org>
In-Reply-To: <e1f25645-c9a8-42be-9a0c-a14e5e9b64cf@linux.ibm.com>
References: <179506024552.1941.3792670534300160146@snowrabbit.org>
 <e1f25645-c9a8-42be-9a0c-a14e5e9b64cf@linux.ibm.com>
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 11:19:22 +0530, Aniket Sahu wrote:
> Both hcalls returned the old second doubleword of the PTE, only the R (or C)
> bit was cleared in the entry, and the entry stayed valid. This also covers
> the H_PARAMETER and H_NOT_FOUND paths that the commit message says were
> untested.

Thank you for testing this, and for going as far as writing a module
for it.  I had not exercised those two returns myself, so I am glad to
see them checked.

Regards,
Showta

