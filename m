Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059DC606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g4c4v9w7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BlVgAfVY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY6Fp-0000hC-Lk; Mon, 30 Nov 2026 13:37:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xY6Fn-0000ga-Hq
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:37:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xY6Fm-0007B6-69
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:37:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796063850;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Wubj5q+lE8umFIc098rtY7hjJods/W8pNQX6GG21+qU=;
 b=g4c4v9w7IyLOig73WUxPZEpLbg0hf0ZDAg0jBWNd1f6VWf/Pon385yYtJCV/D2PbEdX6V6
 0gZxFLETb5IBHn4SmnZbJ7PWNb4gsolETnyXd5p2+oA5VNK+350JbGnJUVsVVlRyiGBxcw
 HyPfcMuHkGee4WVlvr9/zQaVxJWZlyk=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-668-O2KxeFeNMtaSplHWA31uOA-1; Mon, 30 Nov 2026 18:37:25 +0000
X-MC-Unique: O2KxeFeNMtaSplHWA31uOA-1
X-Mimecast-MFC-AGG-ID: O2KxeFeNMtaSplHWA31uOA_1796063845
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55cc3c32e15so126088641cf.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796063845; x=1796668645; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Wubj5q+lE8umFIc098rtY7hjJods/W8pNQX6GG21+qU=;
 b=BlVgAfVYVRZJp3ztBtaz7lDViFnjfr6pksa5Ff/oYrEpyUtVjzO2fWUPSfxySW8iTS
 5izWGOroSi+KZ7hla34KXDiKGPnY22aOADjuD3zo3cGvx3jPQdSL/jd+L/pRcdbZrWmx
 /B2u/ZgfHufYfOt6LJiiTAZvPh1llsfKSfqfeqkJ6qAit0Ka/JP+sQlDv/qGhJOCcgPm
 mHfZz3ZmOe001nRYLRaGmbIZH6gcKXHCB7JsLbei4nbbyB54llfg0BKlwrNvjuLCa2Je
 Fejr6gD8vS8UhcvFg1dHYyw13N+v1xSWjIt4HiX+s1zzqB5csKLd8EB7WBFYyYSe+Vic
 Nlmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063845; x=1796668645;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Wubj5q+lE8umFIc098rtY7hjJods/W8pNQX6GG21+qU=;
 b=eGn0qABRyxpukjcS7Nbdhe7/7gG2WDRU2TA7weEDRyJUw0uZvzLTEiIGfY87OpcUwc
 q1wJEgbnsrOhuojf0oGXTj8KBFM/T8tdtKTS5B8JkXZV5CdsPBNJCnFlRD8q1rQ6G4Xu
 uzTxQbqrMhGnFt9Hl7sPDR1ER2gXfFmGgAUbrrRQi/snjcbiCcld1taOIlqI+gjQY4jA
 lEw7+4szmLCfU1FhaY9cGOm8mZwIwxlqtobKY6cLAipnvmSvAxq70Kpu7e/XbZXS832y
 7tJSp9cFqhOxGVggw5L8kv2ytqgNlffPPJdQtQGmZOGsLeKwyuBaoVhAdV3RfoD7KeQn
 hvKg==
X-Gm-Message-State: APuU4Z/EgzoVS1J4a5LWa0/Iq8udJchxAeV6CgUciVURWXU3r0YFv1yz
 YtP9kRVa/vLWWBIk8cGtpUZWbzORojMcZ/POK1asxFg+K9FV98SHljKo4JrQTRmrzhXpeqfhvQ2
 CSc/RYZYlnfCFbT6guflrtRQI3TZKd+3t9LEOZqoZoUDSbHC/zFp0FTmh
X-Gm-Gg: AZFdTZf69oDfUoBI6Btn8oIuVgUjxHVCoZEiE6dfrFjjQApqI4r7Yb88iwrOZhwaCrz
 821Bva0j9l2aQXw6YokDfwKOCtbjvMCe1ypOueLzRo/eU/zUpLXAvhAwMN8ooZ+UHV74p3lu++G
 1UdJkQGf/sRExg4erG8YHMmBMZ9sVTwa8IQ0T4ikDffEtePkuYM+tpDjrEAx83bnPw5Y847QQFb
 QLauQcckjo7+QDM3e2d+K81K4z8DV6eQRGrEhLlHqJZLkshNZl1ZClMlK8UTDQ5saJl2WqC4/E4
 b20q1F6ELaG4K4jVW4tuWEoCZy/K56jXsVLVVHb+Wu5gCOZqEX3x5Cx3+CNb/43XlvP9nY30uO8
 3RntGpfsKLZA06cYrRJ0crAx14fQkJfnw6D9ZGY8tyhsV
X-Received: by 2002:ac8:5d49:0:b0:55d:3764:8787 with SMTP id
 d75a77b69052e-55d769b99d9mr657275331cf.25.1796063844661; 
 Mon, 30 Nov 2026 10:37:24 -0800 (PST)
X-Received: by 2002:ac8:5d49:0:b0:55d:3764:8787 with SMTP id
 d75a77b69052e-55d769b99d9mr657274791cf.25.1796063844078; 
 Mon, 30 Nov 2026 10:37:24 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d788506b0sm284672841cf.17.2026.11.30.10.37.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:37:23 -0800 (PST)
Date: Mon, 30 Nov 2026 13:37:22 -0500
From: Peter Xu <peterx@redhat.com>
To: =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Zhao Liu <zhao1.liu@intel.com>
Subject: Re: [PATCH 0/5] Fix build with clang 23
Message-ID: <aw3CYnlGDp_oMIyq@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261130125615.728947-1-clg@redhat.com>
 <1407d0e4-8cab-4df2-bc47-c9e94adfe990@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1407d0e4-8cab-4df2-bc47-c9e94adfe990@redhat.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 03:39:43PM +0100, Cédric Le Goater wrote:
> Drat. I thought I was done :/

:-(

> This needs to be fully addressed, so not for QEMU 11.2.

For the existing five, feel free to take,

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu

