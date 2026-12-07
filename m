Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CD3606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LZcg5Zoe;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QSLofXKB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xage1-0001eR-10; Mon, 07 Dec 2026 16:53:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xagdw-0001dx-8s
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:53:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xagdu-0003WX-NP
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:53:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796680386;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=qFnqTapdEtyNh5A3KCP4TLIKI8jYIb+uAWM8VZ9NysE=;
 b=LZcg5ZoeE3qoGIwzAACUvoZtB9whTX4NXr8QFCzHNv/lRe4BnlX0cq20k9LoRG1QAwc7Eo
 mBOsdv+j4v3V/uJ9uZb1YsMcpQqCn7qMQxE4cCL4F+U9tq5j8fhRzuI9W4u9rwqeKIrqOm
 CWozSIO9NiO5pP6DExQ/DU+ESTDbouI=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-310-SlmiC9WsN7afLS5Ixy3F_g-1; Mon, 7 Dec 2026 21:53:03 +0000
X-MC-Unique: SlmiC9WsN7afLS5Ixy3F_g-1
X-Mimecast-MFC-AGG-ID: SlmiC9WsN7afLS5Ixy3F_g_1796680383
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921dd762487so4373046d6.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796680383; x=1797285183; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qFnqTapdEtyNh5A3KCP4TLIKI8jYIb+uAWM8VZ9NysE=;
 b=QSLofXKBam/PRlESacBJcsPXy/ewxzgQaaNJ0yGlqWvm1fHJ/Sfr8zkwRi7pdlJPhg
 YpmMASyEZ/naIAso7ss0H6cbNxnoGdmGgX6EA+KYDje9XtvDNsDIxIkuwoGcyMLM/oBx
 CwaihIeXz7/z6IrDWBtkQyi8NTpBJJ8AvOKEFs2vBbpPclecxYT5MuQj/h6X6B638q1W
 7cXOdvUKeNC/q7NNa8IV+93MXLcrVHoF7bS/gF0Fs/6IxWZjkZ4omAHvbujLwEmiK85u
 +iyjPU5Svc5zdXVbGqBsr+L9ocWow98C/Tkwv+/+RkNQFhsIWeQTLTwMxkBGC4anbshm
 ySqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796680383; x=1797285183;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qFnqTapdEtyNh5A3KCP4TLIKI8jYIb+uAWM8VZ9NysE=;
 b=sdbnyWF/x+YkS7d7ma4S/hHZ+pCK86QTEioePV5e1N6M2ThRaARtF1TLoPze2MHOoY
 R/C1KPPaLtwZdXD6u/AGPFVVkCVZMBf7w71hwOgZusWR1kbB7voA5n5RhqjLur738HET
 uR/OAGJyGb2+rp+4/K+iH58a71l87tiPBX/zCub8tyfJ8e3sWQrCJDn+sa3JBCf5ZEUq
 xbe1x12sE963VB6OQzoaa+AUKTT3HRx4OiGTOstjOP9NTtz6lTX8Jbqe/bMo1ZDe8UdC
 ZDn1pbD1b8CJFFEC4oFE+u3nqDbXsTWwUv5NxT3q/qQerQzk1bZWAJiVUIn9FLdKoIHn
 EcyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFZLHIOzgm/rw08ST8FhZYyYFvX/X1hgEODAFqu7wKbFNKa0dWkHtA2NW/ZXCGzKoO+xdWmupY2ek4f@nongnu.org
X-Gm-Message-State: AB4q+uEQZIuN5RaY1gOGDuzAxczmiK7PTBKE0Z3Af4BeNLJy3QfVIauj
 sw/8GApRP29PclRDH7XB2nl/pKQyW24CTllGfWL3QkMHw6sXQzDzlCvsc2b8kT1DomdL6InFWCx
 YpWtU0tESPPKTah2HwyXtTSYRA7bxhniqMAlsDx1ekQs0ssAouydyX2Im
X-Gm-Gg: AZFdTZc5yAftxbXAwcwICmGcpwX4ms5saaT3LwqK17TTtCyeyLcttSDFWJzLWlC4O5L
 RqX7P47VEWxnnocHIvwtm1S/Pof3myXoxO5Vv5Wj/Wnn3sbwtcbYxy5JEi+jFRF8JMKHz2VfctV
 Cc5gLdpcKDNw04Mbj2AIVpILvxyMRhzuWryL26KuMbpLxB6PwfUMLqe6cmhxU2FnD8nOhI3Z/Fl
 ZJkgvDcU4+ZIGaJZdsdqcMWr5kAaE+Fg0emH8+5EpaKcv5/1Vjc94a5Q9nbJzRYnzR1Y03B0GCc
 /LWWBMZRRhrUnVnPejR28qAghgNegUNLrIDHE5Jmzg9fyewoDbPll5PlPIm5HExa5SAJ8dt6HMy
 ZabJqTvpDj+3WgEDclQEwRJT2WWaPZGx/xmh4htQ6TfA=
X-Received: by 2002:a05:6214:44a1:b0:921:aa:9517 with SMTP id
 6a1803df08f44-921e245df86mr185877006d6.27.1796680383172; 
 Mon, 07 Dec 2026 13:53:03 -0800 (PST)
X-Received: by 2002:a05:6214:44a1:b0:921:aa:9517 with SMTP id
 6a1803df08f44-921e245df86mr185876896d6.27.1796680382665; 
 Mon, 07 Dec 2026 13:53:02 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e04e24efsm99676466d6.6.2026.12.07.13.53.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 13:53:02 -0800 (PST)
Date: Mon, 7 Dec 2026 16:53:01 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>, qemu-devel@nongnu.org
Subject: Re: [PATCH v2 04/13] hw/vfio: Introduce VFIOPCIDeviceClass
Message-ID: <axcqvYFkXCl8BTL-@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <cf69550480bb3b46f3eddfd939241dc61a4fe864.1792758435.git.maciej.szmigiero@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <cf69550480bb3b46f3eddfd939241dc61a4fe864.1792758435.git.maciej.szmigiero@oracle.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 23, 2026 at 09:16:15PM +0200, Maciej S. Szmigiero wrote:
> From: "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
> 
> It will soon be needed to store a pointer to data shared between all
> VFIOPCIDevice instances.
> 
> Signed-off-by: Maciej S. Szmigiero <maciej.szmigiero@oracle.com>

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu

