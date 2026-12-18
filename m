Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C86E606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LpmaqidO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWWl-0000Ia-5V; Fri, 18 Dec 2026 06:53:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xeWWf-0000C8-07
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:53:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xeWWc-0002sJ-Ip
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:53:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797594804;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=DAbmNhW/BCzeR7XGnVQIcAj8XWMWQhXyvtzw4vN76NQ=;
 b=LpmaqidO2F4cQsQr2j0t8dsKksp51dMv5X6n4LZrDwHr9JvEtDnpwr/Bd4Er8nKxVw1DyA
 uNNsUvNw3GZbtbUjLndCGCuQl73AIe0yxoD+9lkzHeMZfLWLhgUxfOJ0cjqcAdXhdyEi0L
 GnhNfLCDqnRhjxogzodh1e4iJuwdZKg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-155-bPQC4uHrMkWKAAZbKKLoKg-1; Fri,
 18 Dec 2026 11:53:22 +0000
X-MC-Unique: bPQC4uHrMkWKAAZbKKLoKg-1
X-Mimecast-MFC-AGG-ID: bPQC4uHrMkWKAAZbKKLoKg_1797594801
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 406DB1956042; Fri, 18 Dec 2026 11:53:21 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id BF3B918001FD; Fri, 18 Dec 2026 11:53:17 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Elizabeth Ashurov <eashurov@redhat.com>, qemu-devel@nongnu.org,
 kkostiuk@redhat.com, yvugenfi@redhat.com, marcandre.lureau@redhat.com,
 berrange@redhat.com, jsnow@redhat.com, peter.maydell@linaro.org,
 mchehab+huawei@kernel.org, pierrick.bouvier@oss.qualcomm.com,
 crosa@redhat.com
Subject: Re: [PATCH 2/4] scripts: Convert hxtool to Python
Date: Fri, 18 Dec 2026 12:53:16 +0100
Message-ID: <20261218115316.113088-1-pbonzini@redhat.com>
In-Reply-To: <20261217145645.154839-1-pbonzini@redhat.com>
References: <20261217132313.3978365-1-eashurov@redhat.com>
 <20261217132313.3978365-3-eashurov@redhat.com>
 <20261217145645.154839-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Elizabeth, I must correct myself on one point.

>> +        line = line[:-1].removesuffix(b'\r').strip(b' \t')
>
> If you had written it yourself, you would have used 'r', which would have
> activated universal newlines, and therefore would have made the
> `line[:-1].removesuffix(b'\r')` unnecessary.
>
> You probably also wouldn't have added the strip() call, which is indeed
> completely unnecessary.

Stripping is actually needed for .name lines.  So you can keep it
(preferrably changing to "lstrip()").

Paolo


