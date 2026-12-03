Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5974A606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLrqIGQ+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYvAy-00019o-7m; Wed, 02 Dec 2026 19:59:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>) id 1xYvAs-00017T-Fk
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:59:50 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>) id 1xYvAq-0001kI-Qi
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:59:50 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 48A5660145;
 Thu,  3 Dec 2026 00:59:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27E11F000C1;
 Thu,  3 Dec 2026 00:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796259587;
 bh=JMhBw141ttNKr9T30EoUfY5tZKozottvzR5HK7ADKVw=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=jLrqIGQ+w0FD342X4kQpv4LxSxF8qaQN3eGMIEFN14qjlEgR3CObC9YeNbfyeIk+D
 bLoQnRBHr20Y5w/MjkePDdRWVB5pX6rda0bLE4hv+SiayEOIIiNEFEl1yv3cP1bsHU
 R3k49G71VrI4cP17V2JYjcS28Gu9dl9VBbDHAFB59Wf4iwnR1wPLMOH9ciJS7+cW6I
 SMuT8cgMY0/6wRijX9iw3sGpbIuW8aY8b+ZyZJI3JpobEKYT4YYDRFbhfJDbEczT3M
 YP8/alhBMsozSgiH8xkNvcrUjbdQxIscFEiYXNBRR91z45HwJoRZ8UhPGg6mWwBodf
 3STGfgf2B47BQ==
Date: Thu, 3 Dec 2026 00:59:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Anisa Su <anisa.su887@gmail.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, mst@redhat.com,
 junjie.cao@linux.dev, qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 3/4] hw/cxl: Set CEL[11:10] Valid for the FM DCD commands
Message-ID: <20261203005942.46b52f79@jic23-hlaptop>
In-Reply-To: <aw9XXfR26uLdgQ4h@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
 <20261130154517.3480390-4-dave@stgolabs.net>
 <aw9XXfR26uLdgQ4h@cxlqual>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=jic23@kernel.org; helo=tor.source.kernel.org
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

On Wed, 2 Dec 2026 08:25:17 +0900
Anisa Su <anisa.su887@gmail.com> wrote:

> On Mon, Nov 30, 2026 at 07:45:16AM -0800, Davidlohr Bueso wrote:
> > Set DC Region Configuration, Initiate Dynamic Capacity Add and Initiate
> > Dynamic Capacity Release report a configuration change after a
> > Conventional and after a CXL Reset, bits 10 and 11 of their command
> > effects. Per CXL r4.0 Table 8-254 (CEL Entry Structure) those two bits
> > are only valid when bit 9, CEL[11:10] Valid, is set as well.
> > 
> > Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
> > Fixes: 42cbc937d4f6 ("hw/cxl: mailbox-utils: 0x5604 - FMAPI Initiate DC Add")
> > Fixes: fdd48ce20ce1 ("hw/cxl: mailbox-utils: 0x5605 - FMAPI Initiate DC Release")
> > Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>  
> 
> Thanks for fixing.
> Reviewed-by: Anisa Su <anisa.su@samsung.com>
This one I don't yet have a test harness around but it's on the todo list.
In meantime indeed obviously correct!

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> > ---
> >  hw/cxl/cxl-mailbox-utils.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> > index cbd6ebf9fea2..5d225ff4dd28 100644
> > --- a/hw/cxl/cxl-mailbox-utils.c
> > +++ b/hw/cxl/cxl-mailbox-utils.c
> > @@ -4571,6 +4571,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
> >      [FMAPI_DCD_MGMT][SET_DC_REGION_CONFIG] = { "SET_DC_REGION_CONFIG",
> >          cmd_fm_set_dc_region_config, 16,
> >          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> > +         CXL_MBOX_CEL_10_TO_11_VALID |
> >           CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
> >           CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
> >           CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> > @@ -4580,6 +4581,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
> >      [FMAPI_DCD_MGMT][INITIATE_DC_ADD] = { "INIT_DC_ADD",
> >          cmd_fm_initiate_dc_add, ~0,
> >          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> > +        CXL_MBOX_CEL_10_TO_11_VALID |
> >          CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
> >          CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
> >          CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> > @@ -4587,6 +4589,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
> >      [FMAPI_DCD_MGMT][INITIATE_DC_RELEASE] = { "INIT_DC_RELEASE",
> >          cmd_fm_initiate_dc_release, ~0,
> >          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> > +         CXL_MBOX_CEL_10_TO_11_VALID |
> >           CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
> >           CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
> >           CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> > -- 
> > 2.39.5
> >   
> 


