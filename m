Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18ED606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P04g0is8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3c-0005t1-9c; Wed, 09 Dec 2026 02:25:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3X-0005r4-TU
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3W-0003zQ-GV
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801138;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HmnIX1fhmc8ALCJK77vZvQwH6JXkBMM4j5BY1Vq4hGg=;
 b=P04g0is8/FBin4Kcm5iJ5+ymj64oQtQKH8fdlxu7kVZ9ka7SFHtoPliPsHaGUR12RfIwrT
 5HpuI/aw7S5mq/CqrMO4wWXbOp7xT97oDtNrwfNxVzj5trQWs1McRUOsJR0W1EZ+pD3ghz
 vcUbZjMokY21n2pwW2rcLY5vc2asUoI=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-118-BkQfWm3kNyG2UpGPv2PfVA-1; Wed,
 9 Dec 2026 07:25:33 +0000
X-MC-Unique: BkQfWm3kNyG2UpGPv2PfVA-1
X-Mimecast-MFC-AGG-ID: BkQfWm3kNyG2UpGPv2PfVA_1796801132
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 23B7B19225C0; Wed,  9 Dec 2026 07:25:32 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6B592B9E; Wed,  9 Dec 2026 07:25:31 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 12/16] net/slirp: use slirp_find() in slirp_lookup()
From: marcandre.lureau@redhat.com
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 marcandre.lureau@redhat.com
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-12-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-12-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108677.1222164.15284438392796327691.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=370;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=M/b64xnOPW6tX7H88/WrF/RrGdF6txhjaK8OL22PhnI=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJCXaxe2020KXqF1LVe0o7Nv5XQNSHZbM7Ed
 rirWovYBbCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5cz4EACexVqGEtCm8Llanvf65Ar/6EjwtXDoj86fcPyq9bG11mF7ErXkORaZGC0ynbEXuHqKMzf
 +aBfIjZ4oKzNzXjSR8AbdePzrRccyllECQnuIo4gXUOKjKboGKb9VXO2A+45NG5S2iinuSSLPt4
 VGO9ZydohzxriVoAIl/wJ9SfyWLuk/B8OFCGmhC7mdrLGdHr4nlbzBNgogwnb+w4KEGMby1jyCt
 /h9YhsCSQjr/aAU9lxbcVRrvwhLBV33H1Heyvm/fCMYpKFFjjM0ppAho9LeKpH5X2bGIgZpKxNP
 FqFCHYkSXDjGwvLUVJQu1Q9o7Kx/jNxsA5nZuQFWNYmSi+85Z3vR2UVEZ4tO1NAkYjwuxu4iYxb
 eZYW2ffO+xwoCB76Twti7ji+0zXevV15G6OcRkh3SWNkp+DpgEWTskywzViQ/d/5Y4O8IOULNtM
 sf2F94srrw5WSbkA/5hkfABbX37j/TJJeDH82GmGXc9dZ/PTUhgIMAfUAlkfex2JjCVvvrW0K7q
 zHGXZsk31mgM0QyQakoCuf5/CJ+3b90c1rTqmHNNW7+vHQHbJ42OmNSduzX/ENt4IlJsOIyYLR+
 9tsN7q2e/TcQtHoUSw1JCWxIjw7oG3uidlivKrrbhrdv8rbFHLXNHfN0il/qJvO50Kb01EhcTpu
 FNaTDcAxX80ESGg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Look up the netdev by id with slirp_find() in the HMP helper
> slirp_lookup() as well, so that HMP and QMP share the lookup and its
> error messages. The HMP output is unchanged.
> 

You could introduce that helper and this change earlier.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


