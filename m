Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC4D606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WHDaXw6N
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbl4-0004IH-6J; Mon, 21 Dec 2026 06:40:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkw-0003rn-5h
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkt-0002Vz-Sr
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853239;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=6F7roYr8kplQUqzfiLQOba6qsk5z6CWpYONlHmK9u2w=;
 b=WHDaXw6NKtOq8qIe5/tgCmaInyIYZwYhwh97Et8sR1d4jxI+NAEp1tBUGD10JpftPsqThp
 QBE+Pp2JrpnZjl5QPs03ah29RbmUho8Mr5dJAn+9XJal+YxE2PKERmeWzquJHxXx1GESfw
 98714VmQREAzTfcOTWsVmqwfCRFpSN0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-615-Nc_5rUHBMhGTgukjFYHwVQ-1; Mon,
 21 Dec 2026 11:40:37 +0000
X-MC-Unique: Nc_5rUHBMhGTgukjFYHwVQ-1
X-Mimecast-MFC-AGG-ID: Nc_5rUHBMhGTgukjFYHwVQ_1797853236
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AC3A71800356
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:36 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E89B1195608C; Mon, 21 Dec 2026 11:40:35 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 27/27] qom: assert that the interfaces are secure if
 object is
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-28-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-28-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315059.2414377.16967954368861469315.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=614;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=PvHTWxB3XryLci+cvS3aDI5xxweTIQIV7SFeJl1Fgxk=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/jkKAVPX0xyKoXLocxuMNFiW/SlCe6NJzil
 d6Mh+hVOmSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4wAKCRDa6OEJdZac
 5VfpD/0YeVuzTO6jJlp5/NSGjPj6/5nX+aayJDBgCltYxnEbtit9LuH9TjoafWuDDwInxBSkajS
 /DCneaezF0H6gr9WEGtnB3wSfdcfaPg+2/LXjLhtQu9+zQwtPP8LsvPZh+0S/Y3apGqBTsXi3vE
 g7A+j7Wsd7j62KdSbtAXnr9ihCPaYC0Zip0PDxhH9pFykD8rZUajgtbo5jBECL2CeTmB+dUHe06
 h27glUAiDtxbkTNV9UePUyySrQi3rrzLy0SboNLwt7naHSjQxPg9B1oZ+C9QRCfXE3mtnVOO+1X
 xfKr1s9rgc3obFKS0E5lzFobX454lbcKqOb7vlJjVSm8O8JnXEe7Y/lmGeySbdQ6Yi3LwsxcsG0
 h3JGrfMJywoOl36KfEWTLv4LovpgFzycMMA9BroyZ94S3NhOgETXew2n3eOsLdVZPocQ6k/USZv
 guzOpWePBtlNcSnZT9ppi0Zp9eC7xto/3yU7LRdpqmnsXhWXz5/Gg2KKFA3dFLMmmL/DqQ8Gy7R
 eJ6Ce+KO+6KSKE5tHqqEx+mFdUfMwTCYhHQGNRQvOtOtnZBbf5wJHRhodHOXZ9giyfa3nBncDC7
 5HaOc4FDsBoa4h2grlLuPheoh/QradO4THSgQK1Ofj5cebP0VzZsoxl4UKVu745DXYnMC8AjGye
 2V4+kDAJERWeXMQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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

On Fri, 18 Dec 2026 11:17:04 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> If an object is marked as secure, then by extension implemented
> interfaces must also be considered secure. Now all current
> interfaces have had the secure marker added, make this rule
> explicit by adding an assertion during type registration.
> 
> This will cause tests to fail (abort) if someone does inconsistent
> marking of the 'secure' attribute across an inheritance chain.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


