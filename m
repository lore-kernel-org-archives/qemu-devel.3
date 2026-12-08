Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BC1606A6A5
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fRlLi6DQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m7rJCg4h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xatd2-0003L1-MA; Tue, 08 Dec 2026 06:45:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xatd1-0003Km-PI
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 06:45:03 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xatd0-000303-1p
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 06:45:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796730300;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wwboMsnRyTiMEgbO9hXkrQVugSBNXtwQ+85SEk2lBLY=;
 b=fRlLi6DQCrEZ1dJiXf18oaUJusDRNoJHLBBQwcIlyLrQC+qDBf9r6SrQ8P7wubG36rm3nY
 sU3VutBfe1uisUMxOph1nuTXHXoWp5R4TYLWWiDhWmeMkBha9++qA9+sXLwi4ZJKto7NO/
 IBB/gXGFBUVn2TyxjPDu7eRgd9cvWhw=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-160-tryCbRdhPE6t8rA5MdZvbQ-1; Tue, 8 Dec 2026 11:44:58 +0000
X-MC-Unique: tryCbRdhPE6t8rA5MdZvbQ-1
X-Mimecast-MFC-AGG-ID: tryCbRdhPE6t8rA5MdZvbQ_1796730297
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4b9fde3044dso34133255e9.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 03:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796730297; x=1797335097; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wwboMsnRyTiMEgbO9hXkrQVugSBNXtwQ+85SEk2lBLY=;
 b=m7rJCg4hhgv+A3m6H7jV/tLy8B4vOO8Vwg4OPrsVEodfGDyEixIoefagB90OK6sLMA
 Mz31xJ0wqFKftaRQ4fn/iEsNdFJ5omDMr1todzhOpVI+FkU2mhPhGwTaQzb3MVKkkOP0
 Mfy047j1X10nqHiEQhaKEunjpwH3bdzf61EBY0vZ0TiXwVARAE0U1BYTzSDMoBKTIpNh
 GR+8CKaB8kKBNOX4ws6PIoacUB+T6xtlWvxbXQzuGTM5b6x3b+Ll8k1+Eptr7HggzcT4
 xkqeTcHUtOHUhipftvP5sT1sY26H834sh8JXwbbmeIruZVsMl/BrXDUd4vJuuuJ0KVMD
 chXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796730297; x=1797335097;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wwboMsnRyTiMEgbO9hXkrQVugSBNXtwQ+85SEk2lBLY=;
 b=GJjJ0/wFGq/4id9h0rHPiHZwTXN/AJTV53MHHpAYfKM575jHgvIb/G2Eg7dB3W2o3i
 K2SXZrgw4CxCUg+AxtujN9sYbzl9ef5w3AAKNGtTvuFYLiyFYIVxggP0Gfeoe9g1r6Jq
 nz1TENqREWMdC6RBtEZIyczUqR5FtPxHmLs3g22N2vZXAfU6JK2pv0aoDzOFyM4wJ38P
 KvdIsWLrx5xsUyuTxSqA3MbRoxvpxT+cwdrJMML9AjRvdHg7T8e3WTCJ9BY/hhS4QgPy
 SQsBlmihtM92BtvSwQ329yeC1cKrtqKpyBiV57IL/DO2IP3m7MJmb3yKHTX8Q2zYwVaD
 aWXw==
X-Gm-Message-State: APuU4Z+jbaU8tUfQ5+HdB7bzJ6pj4nIk/gZB/p7f09kVrZHBsBsIA8il
 SlvFhzSauVSGzhitk2qcsC6+1lgbUCGB3In0vEyUhGzTHyN10IkS1n+HyPTmdXI4AvMPjtBXbSs
 PR/n2zlrFHccryvnXhsMB838Gtmn1fCWHaQC0JxpXEjXb1I4PtI+uGVNy
X-Gm-Gg: AZFdTZfHyWREyehxVeWF3q4XFJYXBckQu3XvJZGRJrB4LGyKaI4U4h3FhiMntDEZ3Yn
 at3n7XZPnc+K/oh3/Rxjr4nVvhShkNRjx26w9XzQ1UD6fCcFFVBssnnmt2d0ZCMlLq1SkXJHYyb
 W9lNf8h7uOKA4SEmPL5t6S1jF4QqKqxQ+UXT1237mi6tn2dD03w5ln6SznPn1L81GxJzR41kc0N
 +N7DlAo6y1GC2qHq/u/aOY/4fH+R4TxGlxkDlplPN2jWWLE3PU+BdO7dYP2BLpnMBUbnzHy5G8X
 1naWgXhFsHdV55Az2rnPSEKP0iVhTn74vMI+W5CuqidlDS5vsvD4IOUKJtyc9Cdoo769q+vzBTo
 HjcPzctJvsiJMdqQ5AAWkx+RdXJgxGtuuMc40OnpQ
X-Received: by 2002:a05:600c:b93:b0:4a6:30c3:1114 with SMTP id
 5b1f17b1804b1-4bbeb8d75b3mr294336295e9.12.1796730297101; 
 Tue, 08 Dec 2026 03:44:57 -0800 (PST)
X-Received: by 2002:a05:600c:b93:b0:4a6:30c3:1114 with SMTP id
 5b1f17b1804b1-4bbeb8d75b3mr294335565e9.12.1796730296519; 
 Tue, 08 Dec 2026 03:44:56 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a59a3sm31382683f8f.7.2026.12.08.03.44.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:44:55 -0800 (PST)
Date: Tue, 8 Dec 2026 06:44:53 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Francesco Valla <francesco@valla.it>
Cc: qemu-devel@nongnu.org, Cornelia Huck <cohuck@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH v2] update-linux-headers: strip endianness-aware
 __counted_by
Message-ID: <20261208064447-mutt-send-email-mst@kernel.org>
References: <20261208-counted-by-xe-v2-1-2b39428258ac@valla.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-counted-by-xe-v2-1-2b39428258ac@valla.it>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:33:29AM +0100, Francesco Valla wrote:
> Deal with the endianness-aware __counted_by_be() and __counted_by_le()
> annotations in Linux headers just like with __counted_by(): stripping
> them.
> 
> This is required to properly use the virtio_can.h header on non-Linux
> platforms.
> 
> Acked-by: Cornelia Huck <cohuck@redhat.com>
> Signed-off-by: Francesco Valla <francesco@valla.it>

Acked-by: Michael S. Tsirkin <mst@redhat.com>

> ---
> Changes in v2:
> - Rebased against master
> - Gather Acked-by (Cornelia)
> - Link to v1: https://lore.kernel.org/qemu-devel/20261107175443.29012-1-francesco@valla.it
> ---
>  scripts/update-linux-headers.sh | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/scripts/update-linux-headers.sh b/scripts/update-linux-headers.sh
> index 3c3a0e9394d2..d3f843356507 100755
> --- a/scripts/update-linux-headers.sh
> +++ b/scripts/update-linux-headers.sh
> @@ -92,6 +92,8 @@ cp_portable() {
>          -e "$arch_cmd" \
>          -e 's/__bitwise//' \
>          -e 's/__counted_by(\w*)//' \
> +        -e 's/__counted_by_be(\w*)//' \
> +        -e 's/__counted_by_le(\w*)//' \
>          -e 's/__attribute__((packed))/QEMU_PACKED/' \
>          -e 's/__inline__/inline/' \
>          -e 's/__BITS_PER_LONG/HOST_LONG_BITS/' \
> 
> ---
> base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
> change-id: 20261205-counted-by-xe-31861019998e
> 
> Best regards,
> --  
> Francesco Valla <francesco@valla.it>
> 

