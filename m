Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D237C606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EStkmZjz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bZaGMGuB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmCh-0002tt-Eh; Wed, 16 Dec 2026 05:25:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xdmCf-0002te-Ke
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:25:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xdmCd-0001Bc-5A
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:25:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797416742;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=dak1V0j9M37aqcf2HiRV/zBfFdAPlgxmCoRVPR7E6TA=;
 b=EStkmZjzARxL0Py6HVtT9RRP/RAd1C0wofi0Cd5j5PTwMJlnZGRDZtuDQ9eaQ4DZn7wAwZ
 vb9qlfiSD+QSK5rpT8pNv8AyPEoYn411ePj+2Yj3luMA+5yAyKqbNC8uaatfqgHKkWgFYr
 FGg9ARlQRuKqPHCluV/yUIvdA2/D3K4=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-501-cgQVqC-qPU2IY0iLqeC-Ag-1; Wed, 16 Dec 2026 10:25:40 +0000
X-MC-Unique: cgQVqC-qPU2IY0iLqeC-Ag-1
X-Mimecast-MFC-AGG-ID: cgQVqC-qPU2IY0iLqeC-Ag_1797416739
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-48e011829easo1148724f8f.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 02:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797416739; x=1798021539; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dak1V0j9M37aqcf2HiRV/zBfFdAPlgxmCoRVPR7E6TA=;
 b=bZaGMGuBd+Wlo/W8YZxRSvDrrjvUAF1JEHFygUXG0Rx3Dan+LmvyCI+yr83Uog2p/d
 2lLjOFWnBBADRLe1vU6Ybz/hAz5fRyG8Ok52rmznNhdldipLf/NCpXIUrESbE3WLf5im
 6PiyBXRvVOtt0aDHnwV32aILXcPqI2oiDyIzF+Ppof8HH3HTJo7FdU1dfio/wE3YkZ3u
 aSx13xEmMZbEtNr1W6IXIxP+x7FMD1ELOcvluetvTVXdxkzqieFyuwKXnshiuG1w1PyM
 JAcdwt0256qnfKsXj4IH5/p/rNz+a9zFofqic3KRn+kZ5lE4q/wf5lpOACLEIvRrjWf5
 wuNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416739; x=1798021539;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dak1V0j9M37aqcf2HiRV/zBfFdAPlgxmCoRVPR7E6TA=;
 b=x5hGwlTptxb6sMQxKRRShS9/BKOkJ19H68ZQQ+jyComWKMoxVU98c/J6Xk92Hsc5v1
 NLQtk7ReSkaH1TxLf/A/toVfLhT2rCbvdBXw2SgKoSKecnaEQ9XMXWEfwbh1ECYHELj9
 Vl695HVxpp/fXt+GDqKdgqaIsjJtm9Hvw2MrrB+rfMNBmiku+c3nNI6c+I70MJVBNo/x
 +dZQ/ohP4mLwmBRwsqDNqY1mvHcnVCa5wYU+kqi5Zqb1OTOMU/ohu0MB9ViPk4ji37jL
 nqHvR+JbdvEIaHDzZWBJu9uYtc38AI0eRz888Ap8WnG4RNTxr3/FLTDu3DrSw6eaCMSV
 g5Ow==
X-Gm-Message-State: AB4q+uF2RDPVBLde9MWkkHNkPU0BifJN3xfqS2bBkVkrJBrS3QhHAck7
 Q1ORXM2kWZgaVVTBd7pvomUj3tnxzVhuthlyd+5PcMDJpy3e9o5o5nhdyhI7XeyWz98JFRnDIQa
 Ii07T6F/4dHRmXub7x2P4aytvsFJmZg5f5G1KGcvFc1ScCrT+HgwW6Uk0PTqOHWQX
X-Gm-Gg: AZFdTZe4kG+mfZGdIVh3k3NV+/KhMmB1aZvyZ+0dHYG4t9oSkUXwmKqXo2/1kszuhCU
 2PAuftj+VA6I/Us9K8PQTk0UPtDVYtmukCwkd0C68L37b9BlHOW0R98L8HGP1NNbKcH42sdtgZJ
 AtGNfKQ/nZf71wkHgDeKhkTjKA5qU/+1gOuJgYhXS0370fZaWzc4FdsFSf2H9dAzOZ5j0LONfqU
 QM7U3BSn3PLk0mlrim3pOg6Z7Cmv8xRIiRzPX6zcs2wfiC6ZbEe5IvedFZ6EQnfFw6gpnPe4OMZ
 Bh+DjKG0jsmK4vI0KA4L0HoQULkjO2BLhlcyv09O0pcpO+Oiy9NAGd79V/eQjNJPEj2tNdMnY3L
 XTm1y6vTubtiydKEMaEO4OtK7YW1x6aQyIH9/DvPP3hMB97NEki99XTQnG2dZ/QoqzeJeKvz/lJ
 XsuxqlWrq1VX2RC4P7rzs=
X-Received: by 2002:a05:600c:3496:b0:4bd:977f:ed16 with SMTP id
 5b1f17b1804b1-4bd977ff0femr4762305e9.19.1797416738350; 
 Wed, 16 Dec 2026 02:25:38 -0800 (PST)
X-Received: by 2002:a05:600c:3496:b0:4bd:977f:ed16 with SMTP id
 5b1f17b1804b1-4bd977ff0femr4761825e9.19.1797416737943; 
 Wed, 16 Dec 2026 02:25:37 -0800 (PST)
Received: from leonardi-redhat ([151.29.76.238])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm132577575e9.14.2026.12.16.02.25.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:25:37 -0800 (PST)
Date: Wed, 16 Dec 2026 11:25:35 +0100
From: Luigi Leonardi <leonardi@redhat.com>
To: Gerd Hoffmann <kraxel@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org
Subject: Re: [PATCH 1/2] hw/uefi: reorganize variable attribute checks
Message-ID: <ayJm1ZiUkS2vSGQJ@leonardi-redhat>
References: <20261215152224.59131-1-kraxel@redhat.com>
 <20261215152224.59131-2-kraxel@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261215152224.59131-2-kraxel@redhat.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=leonardi@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 04:22:23PM +0100, Gerd Hoffmann wrote:
>Add a new function for attribute checks.  Move attribute checks to
>happen earlier in the variable update process, specifically before
>the code branches into "new/update" and "delete" code paths.
>
>Cc: qemu-stable@nongnu.org
>Signed-off-by: Gerd Hoffmann <kraxel@redhat.com>
>---
> hw/uefi/var-service-vars.c | 46 +++++++++++++++++++++++++-------------
> 1 file changed, 30 insertions(+), 16 deletions(-)
>
>diff --git a/hw/uefi/var-service-vars.c b/hw/uefi/var-service-vars.c
>index ef8849f81511..d3e3d164b853 100644
>--- a/hw/uefi/var-service-vars.c
>+++ b/hw/uefi/var-service-vars.c
>@@ -241,6 +241,30 @@ static gboolean check_access(uefi_vars_state *uv, uefi_variable *var)
>     return true;
> }
>
>+static efi_status check_attributes(uefi_vars_state *uv, uefi_variable *old_var,
>+                                   uint32_t new_attributes)

I see that `uv` is not used, worth dropping or you think it can become
useful in the future?

>+{
>+    new_attributes &= ~EFI_VARIABLE_APPEND_WRITE;
>+
>+    if (new_attributes & EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS) {
>+        /* not implemented (deprecated in uefi spec) */
>+        warn_report("%s: AUTHENTICATED_WRITE_ACCESS", __func__);
>+        return EFI_UNSUPPORTED;
>+    }
>+
>+    if (new_attributes & ~EFI_VARIABLE_ATTRIBUTE_SUPPORTED) {
>+        return EFI_UNSUPPORTED;
>+    }
>+
>+    if (old_var) {
>+        if (old_var->attributes != new_attributes) {

nit: what about using a single if here?

>+            return EFI_INVALID_PARAMETER;
>+        }
>+    }
>+
>+    return EFI_SUCCESS;
>+}
>+
> static efi_status check_update(uefi_vars_state *uv, uefi_variable *old_var,
>                                uefi_variable *new_var)
> {
>@@ -253,20 +277,11 @@ static efi_status check_update(uefi_vars_state *uv, uefi_variable *old_var,
>     }
>
>     if (new_var) {
>-        if (new_var->attributes & ~EFI_VARIABLE_ATTRIBUTE_SUPPORTED) {
>-            return EFI_UNSUPPORTED;
>-        }
>         if (!check_access(uv, new_var)) {
>             return EFI_ACCESS_DENIED;
>         }
>     }
>
>-    if (old_var && new_var) {
>-        if (old_var->attributes != new_var->attributes) {
>-            return EFI_INVALID_PARAMETER;
>-        }
>-    }
>-
>     if (new_var) {
>         /* create + update */
>         status = uefi_vars_policy_check(uv, new_var, old_var == NULL);
>@@ -526,16 +541,15 @@ static size_t uefi_vars_mm_set_variable(uefi_vars_state *uv, mm_header *mhdr,
>     uefi_trace_variable(__func__, va->guid, name, va->name_size);
>
>     old_var = uefi_vars_find_variable(uv, va->guid, name, va->name_size);
>+    status = check_attributes(uv, old_var, va->attributes);
>+    if (status != EFI_SUCCESS) {
>+        return uefi_vars_mm_error(mhdr, mvar, status);
>+    }
>+
>     if (va->data_size) {
>         new_var = add_variable(uv, va->guid, name, va->name_size,
>                                va->attributes);
>-        if (va->attributes & EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS) {
>-            /* not implemented (deprecated in uefi spec) */
>-            warn_report("%s: AUTHENTICATED_WRITE_ACCESS", __func__);
>-            mvar->status = EFI_UNSUPPORTED;
>-            goto rollback;
>-        } else if (va->attributes &
>-                   EFI_VARIABLE_TIME_BASED_AUTHENTICATED_WRITE_ACCESS) {
>+        if (va->attributes & EFI_VARIABLE_TIME_BASED_AUTHENTICATED_WRITE_ACCESS) {
>             status = uefi_vars_check_auth_2(uv, new_var, va, data);
>             if (status != EFI_SUCCESS) {
>                 mvar->status = status;
>-- 
>2.56.1
>

with or without those nits:

Acked-by: Luigi Leonardi <leonardi@redhat.com>

Thanks,
Luigi

