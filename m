Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39AF606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5uMfuLv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYvDD-0001yC-F1; Wed, 02 Dec 2026 20:02:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>) id 1xYvCz-0001wd-TI
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:02:03 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>) id 1xYvCw-0004NR-90
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:02:01 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9336D60145;
 Thu,  3 Dec 2026 01:01:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32CD01F000C1;
 Thu,  3 Dec 2026 01:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796259717;
 bh=nvd4uG0lDcyEfLjM0kk945k91lIRSMDiALt2y/Gwuok=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=Z5uMfuLvaYRJX+v+S09UUupOQRVocq9tlIpNC4q7eqUqxfVELML78T9+vDc/tRe+v
 titlVn31JNATK3rOFu+1qvlFUH/PMHA5kFz65qYi9jeDzAQHdjSBwRigHcKhyRs0OS
 Zx0ZgVL2W28n3It+XBMiEE/Zs73XEaAFs1kmGws3qr4WKp3/eOlNVbqKbu0JxQoE7y
 j6IZvk0UiHHnIBokKO3aTwvEp+/4LhAyMV3tu0EIIA4FSKD8NnuEIJWKRa6kLEm+zV
 Gnpi1kjH5v8Xu4/x/SQyXKmg2Sf7KDCNEBPKJfkLlkVpoPFHhwqHTFYzc6ah/7GJDQ
 gQrikuwH0NyZQ==
Date: Thu, 3 Dec 2026 01:01:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Anisa Su <anisa.su887@gmail.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, mst@redhat.com,
 junjie.cao@linux.dev, qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 4/4] hw/cxl: Fix out of bounds read of the CEL in Get Log
Message-ID: <20261203010151.5ff94d0a@jic23-hlaptop>
In-Reply-To: <axCRgxV6Mc1Zuxop@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
 <20261130154517.3480390-5-dave@stgolabs.net>
 <axCRgxV6Mc1Zuxop@cxlqual>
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

On Thu, 3 Dec 2026 06:45:39 +0900
Anisa Su <anisa.su887@gmail.com> wrote:

> On Mon, Nov 30, 2026 at 07:45:17AM -0800, Davidlohr Bueso wrote:
> > Get Log treats the Offset of a Command Effects Log request as a number
> > of entries, not of bytes: it is added to a pointer to the four byte
> > entries. It is then checked, as bytes, against the size of the whole
> > cel_log array, when the log is only as large as the entries built for
> > the CCI, which is what Get Supported Logs reports.
> >   
> I was somewhat thrown off by "It is then checked, as bytes..." since
> that check comes before the offset calculation. If there is a v2, the 2 issues
> can be distinguished more clearly:
> 
> Two issues in Get Log currently return the wrong entries and permit out of
> bounds reads.
> 
> First, CXL r4.0 Section 8.2.10.5.2 requires returning invalid input "if
> the offset or length fields attempt to access beyond the size of the log
> as reported by Get Supported Logs". Currently, the check compares offset +
> length against the whole cel_log array instead of the log actually built for
> this CCI, which permits reads past the end of the log.
> 
> Second, the log is copied incorrectly to the return payload. Offset is a
> byte count, but gets added to cci->cel_log, a pointer to four
> byte entries without a cast to uint8_t*, resulting in the offset being treated
> as a number of entries. This returns the wrong data for any offset but zero
> and the guest can read up to four times the cel_log array.
> 
> Check the actual size of the log and calculate the offset in bytes.
> 
> > So a read at any Offset but zero returns the wrong data, one beyond the
> > log succeeds when the spec asks for Invalid Input, and the guest can
> > read up to four times the size of the array, most of it past its end.
> > 
> > Use the Offset in bytes, and check it against the size of the log.
> > 
> > Fixes: 056172691bbf ("hw/cxl/device: Add log commands (8.2.9.4) + CEL")
> > Fixes: a3de73c2a835 ("hw/cxl: Avoid accesses beyond the end of cel_log.")
> > Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>  
> 
> Reviewed-by: Anisa Su <anisa.su@samsung.com>

One of these I'd already caught with the harness and it got the other
when I told it to sniff around CEL a bit more.
So
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

I think it is perhaps worth a v2 for Anisa's commit text rewrite.
With that, Michael if you an pick these up directly that would be great!

Thanks,

Jonathan
> > ---
> >  hw/cxl/cxl-mailbox-utils.c | 11 ++++++-----
> >  1 file changed, 6 insertions(+), 5 deletions(-)
> > 
> > diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> > index 5d225ff4dd28..f2dfdb9ca4eb 100644
> > --- a/hw/cxl/cxl-mailbox-utils.c
> > +++ b/hw/cxl/cxl-mailbox-utils.c
> > @@ -1206,18 +1206,19 @@ static CXLRetCode cmd_logs_get_log(const struct cxl_cmd *cmd,
> >       *   fields attempt to access beyond the size of the log as reported by Get
> >       *   Supported Log.
> >       *
> > -     * Only valid for there to be one entry per opcode, but the length + offset
> > -     * may still be greater than that if the inputs are not valid and so access
> > -     * beyond the end of cci->cel_log.
> > +     * The log is as large as the entries built for this CCI, which is what
> > +     * Get Supported Logs reports, not the cel_log array that holds them.
> >       */
> > -    if ((uint64_t)get_log->offset + get_log->length >= sizeof(cci->cel_log)) {
> > +    if ((uint64_t)get_log->offset + get_log->length >
> > +        sizeof(cci->cel_log[0]) * cci->cel_size) {
> >          return CXL_MBOX_INVALID_INPUT;
> >      }
> >  
> >      /* Store off everything to local variables so we can wipe out the payload */
> >      *len_out = get_log->length;
> >  
> > -    memmove(payload_out, cci->cel_log + get_log->offset, get_log->length);
> > +    memmove(payload_out, (uint8_t *)cci->cel_log + get_log->offset,
> > +            get_log->length);
> >  
> >      return CXL_MBOX_SUCCESS;
> >  }
> > -- 
> > 2.39.5
> >   
> 


