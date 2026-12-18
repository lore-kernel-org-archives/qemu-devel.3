Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC5C606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0BoRMPNj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xef0b-0008Il-Au; Fri, 18 Dec 2026 15:56:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xef0Z-0008IZ-Lw
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:56:55 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xef0X-0005dp-N0
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:56:55 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b970c6b56eso1163639a91.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 12:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797627412; x=1798232212; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=M5v4LOPqcJ7FCsPUpWNeK3oYi6DDq1AXWapVVUZGRNM=;
 b=0BoRMPNjX0QK4SHa/Sl4Njs8PUCbWE1ST1Ak8j7LqwpXkHpcX7N5Gflz9jFtVBqtIE
 dIrYngayIUtXwkoth5ert/A1v+fLcMU3ARuJg1hidiiJHMoLQL6Kr2bdr0CpbejYrXTA
 v0wi+5zxr1ll7HM04e2aGlTjLfuhNTWKgLp9LHY5/XJV2AuCI289RR1IWUUG1ocLfdG5
 K8irJ1RV/YQN5/SkndSOKYLDG9iSfLF9ibPfaVOpUniUkPNWhPIqZ6p1EUzuuKo6NB6m
 JBu6rZYqjaeeEDcNx74OAAbN9sT+8K3WKYALnF17ALOc5Ek8f+QrK+l7nBoZKz3WPZzf
 f/ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797627412; x=1798232212;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=M5v4LOPqcJ7FCsPUpWNeK3oYi6DDq1AXWapVVUZGRNM=;
 b=Yq0LQfC31Cqhnb3KCoT/Yx1gN3UQKIqDubXCWSv5zg8SsQAiTwR2OF51VFau2Z2oWS
 asIIpolS7S793n9fvzz4/qTEAby+EHYBXRUpdPUGu7wJGBBwucwFLE8hDChA8e36PtQw
 7kzySlaXYtPwTlz0a+DvWVKtvvU/tqR7wrZEiLj8hotVCkrKUUb3MoL0jPMrcIwb92ot
 vKD91+cWBEqy73uRRsugbw8ekuNKdBZntOl6zLR2PXZDDbRu7GtYWbxG5UnMyA97Sdbr
 cbcHW2FSM2o6qybn7ZPaOqhyiRcTOFQ6tErTPtQKrnFEefFCai2NQx2W+iEFF/SMsUeL
 k0Gg==
X-Forwarded-Encrypted: i=1;
 AL+hErHRbkZUehXrkc438bcImuOXmAPYABnVErFfCv2hgh/G9uY948jH4Jo74cIuKIi+SDy9GkGhltHAu0zl@nongnu.org
X-Gm-Message-State: AB4q+uGi+j47Nd6Ei8padLP3qHELUQWUia9cc1VEKi1XdcV3zQidAAEU
 xSORvmcCH0IaYLfJtJ4Dchz+WA54CuE6f+OcXATfiVnjzCLZIWvWM+sj
X-Gm-Gg: AZFdTZdiTfNAES0tFdIfiGzP5s9kGY0+iebmWd8T5fKEcQd8MKwKcl5BzcKKsxD06Gd
 CbYLixmevRnW6qPhivWCspGyrNHrkiA0eWFCnGB5hUYHLjg7xnHrI1OeNf2oGhnQlChoFac14YE
 NaoCiD+gmp+PZKiZUiY02AX4TSlYFmz4Vv4cbR8HXmKMgZt3BgTAIhHTuhJgOfv+q9xzA3nYV7y
 7iyHZTJe5mILXYmOci+S1xRhpNHnEhCbdTgIgnhagyPH8yyXezjA86hGuIgiG9Ricakk1f/PxJY
 u11ya3ZpdqqKk/sDB8IrXgCcMNjt48MzQChkrr7IOOR3rlwN20jzSgSIAmLGKWrJoDVJkxnnVMB
 080LozQ1iBfEQJR+Th28EBQMv4p1UrEZnQWNjx0lm/NOuTsabYW982nQcuXQdm+HaEclZOcofMG
 oiYoj5/RrHq8UJrFFvWFdQIvpCDmunL9Xxi6bXAL8f+FXB2iOEhN+S9Qto7xy0DOzF1mLBF32eA
 S6ezPOnbBU/Xt0J/A2kdXj2mC+ZJoq52RA15n8Sb0+klRLe6+iq0C2fB6NHoldBnwTuunkqvtBG
 hWKWGFRp12RGcYkQXhED2hlPpraaAzDTjDVIODkgRtH4HcAlprecUKjLD97+G33NHwhP58aHrkI
 qE/Y2
X-Received: by 2002:a17:90b:35c2:b0:3b7:e55b:c4cc with SMTP id
 98e67ed59e1d1-3b96fe842e7mr5038053a91.3.1797627411345; 
 Fri, 18 Dec 2026 12:56:51 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98c514764sm2890878a91.3.2026.12.18.12.56.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:56:50 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 05:59:53 +0900
To: Anisa Su <anisa.su887@gmail.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
 Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 11/13] hw/cxl: For features check size that would be
 returned not what is requested.
Message-ID: <ayWeyWyVrg6sYPZI@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-12-jonathan.cameron@oss.qualcomm.com>
 <ayWI_LwzUeVZ3jNA@cxlqual>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayWI_LwzUeVZ3jNA@cxlqual>
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=anisa.su887@gmail.com; helo=mail-pj1-x102d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 04:26:52AM +0900, Anisa Su wrote:
> On Thu, Dec 03, 2026 at 02:01:21PM -0800, Jonathan Cameron wrote:
> > Subtle spec point that it is acceptable to issue a request that could not
> > be satisfied within the response size, as long as the actual smaller amount
> > of data to satisfy the request is available.  E.g. can request such that size
> > X is needed for x elements. But there are only y elements, so the device will
> > only return size Y which does fit.
> > 
> > End result is move the check to after the response size is known and only
> > fail if that does not fit in the buffer.
> > 
> > In practice Linux doesn't request more than will fit, but maybe other OS
> > does.
> > 
> Since the same check is in all if/else if branches, I think you can just
> add it once at bottom of function? See below
> 
> > Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
> > AI-used-for: Test generation + spec references to understand the bug
> > Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> > ---
> >  hw/cxl/cxl-mailbox-utils.c | 35 ++++++++++++++++++++++++++++++++---
> >  1 file changed, 32 insertions(+), 3 deletions(-)
> > 
> > diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> > index d443ebb0da..b35113d8b1 100644
> > --- a/hw/cxl/cxl-mailbox-utils.c
> > +++ b/hw/cxl/cxl-mailbox-utils.c
> > @@ -1609,9 +1609,6 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >      if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
> >          return CXL_MBOX_UNSUPPORTED;
> >      }
> > -    if (get_feature->offset + get_feature->count > cci->response_payload_max) {
> > -        return CXL_MBOX_INVALID_INPUT;
> > -    }
> >  
> >      if (qemu_uuid_is_equal(&get_feature->uuid, &patrol_scrub_uuid)) {
> >          if (get_feature->offset >= sizeof(CXLMemPatrolScrubReadAttrs)) {
> > @@ -1620,6 +1617,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemPatrolScrubReadAttrs) -
> >                                               get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->patrol_scrub_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1629,6 +1630,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          }
> >          bytes_to_copy = sizeof(CXLMemECSReadAttrs) - get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->ecs_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1639,6 +1644,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemSoftPPRReadAttrs) -
> >                          get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->soft_ppr_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1649,6 +1658,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemHardPPRReadAttrs) -
> >                          get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->hard_ppr_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1660,6 +1673,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
> >                                               get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->cacheline_sparing_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1670,6 +1687,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
> >                                               get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->row_sparing_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1680,6 +1701,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
> >                                               get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->bank_sparing_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1690,6 +1715,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
> >                                               get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->rank_sparing_attrs + get_feature->offset,
> >                 bytes_to_copy);
> ....
>  } else {
>         return CXL_MBOX_UNSUPPORTED;
>     }
> 
>  +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
>  +            return CXL_MBOX_INVALID_INPUT;
>  +        }
> 
>     *len_out = bytes_to_copy;
> 
>     return CXL_MBOX_SUCCESS;
> }
> 
> ^ instead of same check in multiple places.
Also, should the check just be if (bytes_to_copy >
cci->response_payload_max)?

instead of offset + bytes_to_copy
> 
> Thanks,
> Anisa
> > -- 
> > 2.43.0
> > 

