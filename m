Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E11606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ax2JvnxJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGfh-0005Ou-PM; Wed, 09 Dec 2026 07:21:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xbGfc-0005OT-Fu
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:21:16 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xbGfb-00019z-3S
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:21:16 -0500
Received: from example.com (p3e9c0298.dip0.t-ipconnect.de [62.156.2.152])
 by linux.microsoft.com (Postfix) with ESMTPSA id 1AB3220B7166;
 Wed,  9 Dec 2026 04:21:07 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1AB3220B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796818870;
 bh=b2PcgXPJVJj4yRQxeAo4DBfttjvVSXZv2ueXVOeheWU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=ax2JvnxJjbaTMTsN7Vaf6dYVqjXqmuuhMDaUKO7gJShgqxFHPVJYO8zC+nk67JrY1
 kzC2B0ycEbvDmqyh4qVZ4ZKnl2cpxU3ozkhmPmmtSANaiybsNQCkTB/7PgBpiCfMHK
 zYBnV6nEDEYEWO0CkqmmV6IEXPGCkRoaxc6/LLic=
Date: Wed, 9 Dec 2026 13:21:07 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <dblanzeanu@linux.microsoft.com>
Cc: y@linux.microsoft.com, qemu-devel@nongnu.org, Wei Liu <wei.liu@kernel.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <doru.blanzeanu@microsoft.com>,
 =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>,
 Wei Liu <liuwe@microsoft.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Magnus Kulke <magnuskulke@microsoft.com>,
 Daniel =?iso-8859-1?Q?P=2E_Berrang=E9?= <berrange@redhat.com>
Subject: Re: [PATCH 3/4] target/i386/mshv: deliver legacy PIC interrupts
Message-ID: <axlHs2vrovaDR8CK@example.com>
References: <20261028125308.147630-1-magnuskulke@linux.microsoft.com>
 <20261028125308.147630-4-magnuskulke@linux.microsoft.com>
 <axkr_I8Fspl3El_M@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axkr_I8Fspl3El_M@linux.microsoft.com>
Received-SPF: pass client-ip=13.77.154.182;
 envelope-from=magnuskulke@linux.microsoft.com; helo=linux.microsoft.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 12:22:52PM +0200, Doru Blânzeanu wrote:
> 
> I am not sure about the check below; if I read correctly the `cpu_get_pic_interrupt`
> function, it calls `pic_read_irq` which can return spurious IRQ (7), not -1.
> This means that we might end up delivering a spurious interrupt to the guest,
> right?
> 
> > +    /* vector == -1 means the PIC has no longer a pending interrupt */
> > +    if (vector < 0) {
> > +        return 0;
> > +    }
> > +

Thanks, good catch. yes this is unreachable, probably a leftover from
earlier experiments. I think we can safely drop this and we don't need a
special handling for spurious interrupts here.

