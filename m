Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B7B606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UgeWQv17
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVrP-00052N-Lk; Fri, 18 Dec 2026 06:10:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrE-0004yb-0N
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrB-00021S-H9
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592236;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=c+7PUg4huiQ1aBZJGDAJkHc7SmhddYj2xHHQobvgAq0=;
 b=UgeWQv17pgpBAGHOvU9zf21VaOaaAONamqUsW1Ia/SFPju37r6QK6oGuXnifLJhD/OV08y
 KNmr89pgmaFMY8FPdx9m7Sfh9oNoEZnf0g7hq8/yOIsLZhEkqc5nTAos4X4XpRqc3QTk3R
 e5291epCv3zpWBDKG+DIMmhj1vPsyNg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-652-0UcR3W1zOUm3RZXk9kjjrg-1; Fri,
 18 Dec 2026 11:10:32 +0000
X-MC-Unique: 0UcR3W1zOUm3RZXk9kjjrg-1
X-Mimecast-MFC-AGG-ID: 0UcR3W1zOUm3RZXk9kjjrg_1797592231
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E3137195609E; Fri, 18 Dec 2026 11:10:30 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E5BE91956086; Fri, 18 Dec 2026 11:10:29 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 11/16] net/slirp: record the effective host address
 of host forwarding rules
From: marcandre.lureau@redhat.com
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-11-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
 <20261217-adrianf-netdev-user-hostfwd-v2-11-6351528cfae7@siemens.com>
Date: Fri, 18 Dec 2026 15:10:00 +0400
Message-Id: <179759220030.1359500.6638641947333190740.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=768;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=vY0+henb0sW+xDbg6F3vFf0QmAqCQoYGiq2tvXvR2jI=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJRSLtjbrl1zwA5DdGSM3qgSyqREOpEeV6unUg
 xi0HRP5Iy6JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayUUiwAKCRDa6OEJdZac
 5dMAEACVN5tBqLkVHWTPDq6+C3yGpUb/oHKkLB2RhT1Et2Oo3CkUApZnBDbfkAjKnndkSkwVtWa
 ipzZWlPbcQ7pTE0hJeGQBTXb6MpRp76M5S2Xc6D2F096KJgDNI1mfCwtnYbuzgzx5ZAf+hziMJP
 1j8Qx7oaSr/xh7e9k6QUunnuIs7BK+o8f+bhBSGzhWsbFv/pKiAnVx1eVw0ocKMdy816/c8E+TY
 wHfwhEHV8X6KXS2U/qVZtH9c/KH4h6WDF5FE2xibahnHDQU/vt9B9K8BGr0m62hZ+lqVR5Fvpo+
 WQ0z3qpMWfHttHY8OxzIZoam0cF2pCJXl5ZEFNkf113NevPv8Yp7c7BgrjrzfKQWOUG4vM9ZHXP
 TXEHnfj0NZcedUS1SqIKhyehJmW19dRDo2Apsu1s/lw2EzQMWVGxHM57UYOzB2EwhsjVd5JJuuI
 UfyIl7Y670bY/LeYTk9E6hUJcT8/6/fzx9IGfjPNwb094V4J/kfF5S2fBqPuN0A/Zf2R9ljtM8j
 /RYSS4uz0f4lW9CwHfS5Giu3nnLQM3QVjIW+gHQeshOMTGZNG4jwqQ1ZGoyVNDvQSrCOr1gzBHO
 3gGWjgT8EIIKGuk8/22b+CA4xr3GvZnYeHyno8GH+OXTQlGpLdRCjoxqNerxPeakdH2qccEZQXg
 PrOa/JYmyqymGcg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 15:51:40 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> A rule with host port 0 makes the host pick a free port, which is the
> race free way to forward a port. So far the picked port can only be
> found by parsing "info usernet" or x-query-usernet.
> 
> With libslirp 4.10 or later, add rules with slirp_add_hostxfwd_bound(),
> which returns the address the host socket is bound to, and record that
> address and port, so that the recorded rule holds the effective ones.
> With older libslirp the requested address and port are recorded,
> i.e. a host port of 0 stays 0.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


