Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D03606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Grz6wWEI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdzlL-0003M8-Mq; Wed, 16 Dec 2026 19:54:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xdzlF-0003Lf-3C
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 19:54:21 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xdzlB-0008Ow-T4
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 19:54:20 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-3869f03af6aso150181eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 16:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797468856; x=1798073656; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=w082j+AcG4hWs6sbX6veWTuoRCRNBIDzW1wzETScvmM=;
 b=Grz6wWEI7zQo80cZy619dw5esuKxe+31gd/DobGKZgNJdQ0/OxUMhhs1hhUaDmEr/j
 dPf8FpNH0DQCX9679Ex8GNNyMEFgybc/vPgiX/r885ePY9i5IFXhbtycrtttUTJIDJbB
 L8Nsy0CMvQJhfFRk/3FzfzurUzsSeH78X+Vfd8NHKFYAtrpswj4F8s+Mii6VLzU9zNh4
 XmDusn9nBWLxuT75/Efa/pWBp+VKlXMGhEstq2Dsb8nBVJhUUQRmTQ6+RtVykpjWwNk1
 xXd9lTd3gJrIMWYOihOtNt6Jpvx+ee6qovoSOUoVahM4AvyAgP5z5qERSVLMk1W4T7KW
 JI2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797468856; x=1798073656;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w082j+AcG4hWs6sbX6veWTuoRCRNBIDzW1wzETScvmM=;
 b=DTNdSiGLyZhmZBG07N3ms/Y1UpVVVKJdiGgugHijGWTrCPEK9CeZosbZMJe23w0JV4
 CNoNA92XfRN+NFstBYAFm5A+OpRPE9h9fEM/YF/MeSgt9+qxMWSXMwomUBl2V8HeE3ly
 XN4oOcMBh4a5Lg4ypg8BwH5M16qQo19pvn6AmyUVD9sRpev1UxsE5TyWP0eHmtytTFda
 dMdOCo8CHLOmRXq28khof0oLLiqLW2Vc26p/P2OzLVIzROV2Vlpgb2GeMcq/RWbrGj1M
 G5IHpcCooJYHyXwdJHapzLvKp9PscNhaYoY8mC1QIP0ztEUDv4bOqKkPEygLzfX7YQYA
 tS+w==
X-Forwarded-Encrypted: i=1;
 AL+hErEL0018ZaXqS/gV98pfrzWtzw3dKQo8hBZ6hf2awrCg8Aobu3qzjWSaj7bfeZAFCvLxSjGxFINSIuMM@nongnu.org
X-Gm-Message-State: AB4q+uGS7D2JBnVZtaq6dnyI6rkQHxaxKFsXr8qjk8/nRGOTTMHC37nL
 imRSe+qhVK2n/e2QQxsWbGTI4LyXIKH9bVGtHGzpj3U6iIL5HhTVn+/S
X-Gm-Gg: AZFdTZefcOc4XbGmYZYYW7ChENfIwKPuQX27eJLhdbtGH57DqU+tSdug4ETcbfsAz7e
 d3UlEL+zxGvXXXGHzeiquDMz9CLsJRosCQmz7rJleJK2HQ10ZfSyGnkUnlXpXiRltkgHvw3Fw1A
 kI0PT28aSozjag90VAuPjrjmZ7gAh0pPv/8Fw8yaR8Ea6avyVo69qAlEHYjjEH2opym4NfSfIx2
 ntnLnJ8E7guqVDxsiSm6YABLcdUuxx/MAyMa5YiZh7/GMhDNvHr7nyy9pImhT8JqJxnvXsIBf9C
 r7mJUlA5JfanWCPlIfAqBrqnggHrrZbyhOBpffwnos/VwqG/bqB8PGXU3KsLPB0jAQJgPDyJ4zr
 nZETiFbzWxkXo/9fyQoVwuWyxMIoBcWj7yWe++XVUvOHf4U0qslcoI3+0ahvlBld3J3MYO7pqlR
 T+ZlDeNt4jAfzftiq0mhswXcXc+T4adHAA8AsosAeP1yvr9/qRhtrAOv0Bx72ehEzsY0GeOBR6E
 ny1G5cicblOQispodVoZCjHiTPzq3mnSXgpWq0CXJ12bwZ5LjjRgN+wwbK1MlWjorffiDMZrtbA
 4O3vdwA/6wO1hQqCCjuzmrUgm0tt+s+6mu8l/QvPcExKYzt2zG5WZb1hI7nP6CaNeRurfl3He+S
 YfsFA
X-Received: by 2002:a05:693c:8801:10b0:386:a75c:4a78 with SMTP id
 5a478bee46e88-38a65a458a6mr1736253eec.15.1797468856073; 
 Wed, 16 Dec 2026 16:54:16 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419ca5a3sm14968459eec.4.2026.12.16.16.54.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:54:15 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Thu, 17 Dec 2026 09:57:21 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 03/13] hw/cxl: Reject undersized maintenance commands.
Message-ID: <ayMzcUCPTIndCf-2@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-4-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-4-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=anisa.su887@gmail.com; helo=mail-dy1-x1331.google.com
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

On Thu, Dec 03, 2026 at 02:01:13PM -0800, Jonathan Cameron wrote:
> These commands take variable length inputs so the handling code has to do
> the consistency checks wrt to length. Result is fairly benine, mostly a
s/benine/benign

Although I think Kevin mentioned in his reply that before this patch, an
empty request caused SIGSEGV, so not so benign?

> case of failing to return correct error code. Earlier fix prevented
> buffer overruns for all variable length input commands.
> 
> Fixes: 5e5a86bab830 ("hw/cxl: Add support for Maintenance command and Post Package Repair (PPR)")
> Fixes: da5cafdc4ddd ("hw/cxl: Add emulation for memory sparing control feature")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
I don't know too much about this particular command but fwiw:

Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index ff5cee5230..8bf4645762 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -2117,7 +2117,7 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
>          uint8_t class;
>          uint8_t subclass;
>          union {
> -            struct {
> +            struct CXLPPRMaintInPayload {
>                  uint8_t flags;
>                  uint64_t dpa;
>                  uint8_t nibble_mask[3];
> @@ -2127,6 +2127,10 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
>      } QEMU_PACKED *maint_in = (void *)payload_in;
>      CXLType3Dev *ct3d = CXL_TYPE3(cci->d);
>  
> +    if (len_in < 2) { /* At least class and subclass */
> +        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
> +    }
> +
>      if (maintenance_running(cci)) {
>          return CXL_MBOX_BUSY;
>      }
> @@ -2135,6 +2139,9 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
>      case CXL_MEMDEV_MAINT_CLASS_NO_OP:
>          return CXL_MBOX_SUCCESS; /* nop */
>      case CXL_MEMDEV_MAINT_CLASS_PPR:
> +        if (len_in < 2 + sizeof(struct CXLPPRMaintInPayload)) {
why not use sizeof(maint_in->ppr)? Then no need to add the
CXLPPRMaintInPayload tag above

> +            return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
> +        }
>          if (maint_in->ppr.flags & MAINTENANCE_PPR_QUERY_RESOURCES) {
>              return CXL_MBOX_SUCCESS;
>          }
> @@ -2149,6 +2156,9 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
>          }
>          break;
>      case CXL_MEMDEV_MAINT_CLASS_SPARING:
> +        if (len_in < 2 + sizeof(maint_in->mem_sparing_pi)) {
> +            return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
> +        }
>          if (maint_in->mem_sparing_pi.flags &
>              CXL_MEM_SPARING_FLAGS_QUERY_RESOURCES) {
>              /*
> -- 
> 2.43.0
> 

