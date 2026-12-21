Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0EA606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TvVfc9WL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkx-0003rF-Qq; Mon, 21 Dec 2026 06:40:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkq-0003fS-Cx
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbko-00024V-Ce
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853233;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ag+CNeyAxqtW/CjvKbZJkc6aFmdxfubgyJeZ04xOGhs=;
 b=TvVfc9WLC4lL2F+lFbCHnAsYVz8yayDhe2LufXaQWWGgdVVO7IoAWFk2nvo+PY2IUEX5zs
 s9iGIlEYHPwuRt0ilDv4g4YOPPz2vwcmrjJkoTKaWwZZliXAr9HD1yoeZaUmW9immJlWYm
 +LFjtuCACgjKKHy1o+7bpIwq5Dd/XEE=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-260-Vsq5roIwNQWjYemvacuUnQ-1; Mon,
 21 Dec 2026 11:40:31 +0000
X-MC-Unique: Vsq5roIwNQWjYemvacuUnQ-1
X-Mimecast-MFC-AGG-ID: Vsq5roIwNQWjYemvacuUnQ_1797853231
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F0B29180049F
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:30 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 170B0420; Mon, 21 Dec 2026 11:40:29 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 25/27] hw: mark interfaces secure if used from secure
 ppc machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-26-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-26-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315057.2414377.16677670124091950940.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=329;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=PvTFuHA9njoqZkXhNzueMt6KH+6UqSoNhemDEQ4XGv4=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/jy7u2qbLxB5jVLdA0tmsOSlQjst2RYzGpf
 cmC1spSG2SJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4wAKCRDa6OEJdZac
 5XoqEACF0qDa1fxN/7MUzPA5OHbIBKQ9Rd7M760QsoKykDWYFzYWGSlRO28Yh750E1wMYSjLl5Q
 hIcWiJusRE/gYY3sYbsE+rD5JnYSfixh365i3j63ENxpKUvlP2EGZDuCnJkMPu3JYJCb7Fs1ptd
 rmXItYVDEL2drd5iRy5tPTxdvsXgYi5oaWShycS7BQVWkB/99c9mFRGAwTZLaTM6mBm+wuiqgPx
 DqnmXNz/Zli0uUZpGTq+ra1bLQj8cwrMTaV/HgMAZ3DtDx1Knfg3Oc5FSsXSJDupA+UAQHn6zf5
 6vonSRts81B/NkNqbBklPzPnc3KaAXtzz8qZPjJLtfQbWBT09NAKDjOXk0ykx9fnqMz4tOIrYDa
 VAvvPqEQCUg3UUCs6yfXepEn/dNN0Ed8mUoeQkfmOK+D8mieU3GQqvP+tTJ+XZDWSubbvi4rB2J
 bTJ15naQ6mS4lCdyWHjIlHUviot53Vi7OSaTup3vN0iXmugsi54/mX4jdBVpWaK7uWSM9jJcftZ
 rX73weOxhX+0787AkO45RoZJSCDeFs7+gDWchu2txQ+5x7gCVr8TMaJ+PWDNpeu8pJV6xF0/kgg
 sATu9fUVchqIJrmuWBKktaI5axBCsSMj53qGRwg00MfVYxpiiyLJofE5kT49h9t4YKAgNi+KT4z
 R+HooAPs4WoR2Hg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:17:02 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> If a device is declared as secure and it implements an interface
> that interface type should be considered secure too.

Acked-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


