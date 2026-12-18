Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF3C606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 00:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/t2HO6S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeLmK-00062m-En; Thu, 17 Dec 2026 19:24:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xeLmJ-00062c-3Y
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 19:24:55 -0500
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xeLmH-0001kg-57
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 19:24:54 -0500
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1b5ffcf160dso1207231c88.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 16:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797553490; x=1798158290; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dMbJwsjtlI3OJTx2MrEIIMY866bDMVbEilz9/geFV18=;
 b=M/t2HO6Sw5o9ch+jwbG9CDTXP75PWEDxRV5w47nseKeFJd2LaVcWbPUFvhVfxXW7hD
 K3X6cHQnZ6DgFPgxPvUK0cG5M7caykoWp0gRj1NCABU7RE6XcZBbp8eIHvm1tOcf0bsy
 fTsIqgJyIIW5StGxe+PVvsLSKYnJrlU4ZpQLsleMoR1jlh55Ji8Lj2qaDrYZNUnrFxfF
 BZIT6SMAKQkAmnExyX7TgIXUGh2vt4/SoP1X5YNYPph0Skn/YJSx2isC75MSqRfmwjZr
 BBzLQiEVFpO+2ZIDKD1thk5GjGUYRAdEiq4CkV1rxvDnZtOBt5y+937z37KKQnlsylah
 6Z2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797553490; x=1798158290;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dMbJwsjtlI3OJTx2MrEIIMY866bDMVbEilz9/geFV18=;
 b=x+3+Y8pbNHiF0WLFv7DSv3DLtsCzwGtUG50hZh1klTaKS4ancXxnK44vhzmHvhLywH
 0fzAfWxmhKoSb1426vgncsdAvDx8Fp7MNNup1CM/Pjl+wXLFsjVVY9t6AVEU4T+/0nk/
 TRli6SRch/nV0Xs/VD7lQOdUtEcs7x8Lp2oIi1iluN+zCRDJjGwPzN57gYVZynZk1cpV
 DdFy/N7kGxpF1NIPjH5cVWwpAkN+Xb5B7Ua2hN5ej7JT5l4+ZMrpuQtDLdSNFsdV/k1E
 5muFq1bHkVsczTcetRafgpfKdVWmxWz+tRrWlgYqUnk1BDVsgXmZYpUpNcyrLwHOyHs+
 Fasw==
X-Forwarded-Encrypted: i=1;
 AL+hErHRcjJKfTWRMVy7zuXs7Jl31wM3mhYCoqNRYkAKNs3bU0KuD37oGmEKu/uDeW84vJVD+1bINzpK5vIn@nongnu.org
X-Gm-Message-State: AB4q+uFqc0g1rg80mj3kzPnmbd4oSgl8cMcWTJ3IBsfgUpO7Vu8DNDn5
 om79ewrSxCrFz3LOr+SRe0aIWUuavNb/gkgPov392m3/MwhFZiRgE5h7
X-Gm-Gg: AZFdTZcXcR6bVvnkS/L29+4F+13fZ6bkjTJNtUPUeJjxT+CywRsLCNcHTENHBEc1RHQ
 JBxr9tn/2athfwJHhSGRdT1Kb6Y6VqvKTP18YvvEPskhaW5s1WDXiBZs29IwtZ/1d0TSzsa01wK
 C7eE2Xf1S2c308moUqN+kpql2hlTz/sPnoPNhkQFsY9LE3j+R0j+2/KvI9JeLh5/XUFoORybLTG
 EdjEJn2Bm5nfaxekkW7gaENToVOj0xNk94g6/BO8eKnbMVRMMXtY7igkEVuq/zCaygPq9R5leIb
 aBYNaCN0aEYdF7Caha8hRtMus8fXLoPwespJSYW3313+iYVG1+CIHOgvgNyxdThKEn4CIk1IiPe
 DMfsSGqITQ5cO8zibTFylMmG5w+uNoJMd5zYxyNDLNRZAt99q5trTFMyzQ6c3kDRNWAQ3jbSSJo
 kPzKr9X07T1JC21I3HcmFMQZncbe2uTEMThFcASK/Ar0Bm8vUvaZlmbUN3gVA6mRdYMyUASaYwT
 flyghoyvU/Fnt4em7aDqxwQrHT9gwvXbBdq5rY32pHCoGFBA9QpPtkzhee9dVXpgzrkX4L3WwxL
 fUf8mdGTZ1HOMoMHv28KIalkftEmvHgdlQT93y55O0O6EDF30vjdhjtHrVycgW+w3Cx1MpF2Eon
 cqa8I
X-Received: by 2002:a05:7023:e46:10b0:1b6:15a2:1af4 with SMTP id
 a92af1059eb24-1bc0b0ae653mr3077883c88.22.1797553490365; 
 Thu, 17 Dec 2026 16:24:50 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b784187b86sm20633497c88.3.2026.12.17.16.24.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 16:24:50 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 18 Dec 2026 09:27:54 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 06/13] hw/cxl: Implement missing clear all events
 support.
Message-ID: <ayR-CjiSUDDDzTea@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-7-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-7-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::122d;
 envelope-from=anisa.su887@gmail.com; helo=mail-dl1-x122d.google.com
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

On Thu, Dec 03, 2026 at 02:01:16PM -0800, Jonathan Cameron wrote:
> When clearing events either they are specified one by one or a flag is set
> that indicates they should all be cleared.
> 
> That flag is not optional and until now QEMU just ignored it.
> Add the rather trivial support for this.
> 
> Fixes: 22d7e3be0714 ("hw/cxl/events: Wire up get/clear event mailbox commands")
> AI-used-for: Tests that found the gap
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-events.c         | 12 ++++++++++++
>  include/hw/cxl/cxl_events.h |  1 +
>  2 files changed, 13 insertions(+)
> 
> diff --git a/hw/cxl/cxl-events.c b/hw/cxl/cxl-events.c
> index 9302d55321..1e1b230249 100644
> --- a/hw/cxl/cxl-events.c
> +++ b/hw/cxl/cxl-events.c
> @@ -208,6 +208,18 @@ CXLRetCode cxl_event_clear_records(CXLDeviceState *cxlds,
>      log = &cxlds->event_logs[log_type];
>  
>      QEMU_LOCK_GUARD(&log->lock);
> +
> +    if (pl->clear_flags & CXL_CLEAR_EVENT_FLAG_ALL) {
> +        if (!log->overflow_err_count) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +        entry = cxl_event_get_head(log);
> +        for (nr = 0; entry; nr++) {
> +            cxl_event_delete_head(cxlds, log_type, log);
> +            entry = cxl_event_get_head(log);
> +        }
> +        return CXL_MBOX_SUCCESS;
> +    }
>      /*
>       * Must iterate the queue twice.
>       * "The device shall verify the event record handles specified in the input
> diff --git a/include/hw/cxl/cxl_events.h b/include/hw/cxl/cxl_events.h
> index 89f6aad531..784b7423ae 100644
> --- a/include/hw/cxl/cxl_events.h
> +++ b/include/hw/cxl/cxl_events.h
> @@ -81,6 +81,7 @@ typedef struct CXLGetEventPayload {
>   * Clear Event Records input payload
>   * CXL r3.1 section 8.2.9.2.3; Table 8-54
>   */
> +#define CXL_CLEAR_EVENT_FLAG_ALL BIT(0)
>  typedef struct CXLClearEventPayload {
>      uint8_t event_log;      /* CXLEventLogType */
>      uint8_t clear_flags;
> -- 
> 2.43.0
> 

