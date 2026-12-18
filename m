Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CBA606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SxqPfStb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVsJ-00060k-VS; Fri, 18 Dec 2026 06:11:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrN-0005Cg-2x
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrI-0003ll-Ra
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592244;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=H0EDGrbjdaAR9t8v8JyOSfK6Z1RQz1W/HigtjeUOWx4=;
 b=SxqPfStbkxmaJlibamkSkjfte0e0w3ooJLSaTD2rc2g3hJlvbOCUhNssrIRuik+ldDBWge
 4hmKkjM2d/i5KzIAh3rhzQSzsjau+tgfuNYZkYR8cxNHdxnmj2a3tkzxqOrz0Oq3HmSUTp
 prrvEs6e0Q4ikyKWXOsBtTpzK13EYzc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-608-JHj3YdCyPua9vtZzTpANkA-1; Fri,
 18 Dec 2026 11:10:39 +0000
X-MC-Unique: JHj3YdCyPua9vtZzTpANkA-1
X-Mimecast-MFC-AGG-ID: JHj3YdCyPua9vtZzTpANkA_1797592238
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2CBB11800349; Fri, 18 Dec 2026 11:10:38 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2FC601956086; Fri, 18 Dec 2026 11:10:36 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 13/16] net/slirp: add netdev-user-hostfwd-add QMP
 command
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
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-13-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
 <20261217-adrianf-netdev-user-hostfwd-v2-13-6351528cfae7@siemens.com>
Date: Fri, 18 Dec 2026 15:10:00 +0400
Message-Id: <179759220033.1359500.103600423517485340.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=120;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=jmziiGCgXfvYdHCHF4hXkvrBjvqE0xJfhlIG7lasPPE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJRSLK0wA6cjCa2kSTsr3786rR2SigSzhq2tVQ
 ti1QCXUdv2JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayUUiwAKCRDa6OEJdZac
 5aDUD/4o4OOK4aSRY0/dW8bsOCIg6rERw4pFcEPQ+sumgHlUme0SJ6KqzFwOx1NdEpDCTgvNwZc
 Cgq7l7hQVHqlGW1uQ5WyTuLGH3K1HKjmIGhA6zDZvJD8Od6qNLxyujuuH/ATZyjwA7maJE0R0Xd
 OPY6lEYMIKsEniWExhRHY0I9HASD5m1RXm/1A1dgiZiN1Z5VXKbF3mqDSvxN3sdLiUnQ6gxKhGG
 du2OW4phNGxyG8PR3xyZmyd7wQba1rlbK+RFPHxmuRWL/T8P98eqPY+FdSbYs/qSxetdnTcXSmj
 /XAaB5mNkYlM1FD0aEE9VtqgOs8v5DmhSNNWnGWZHZE8FCNCdgNkFhMAV9gyZp79hGuPBY7lO5w
 LDJPcrfolErSEZN9fCW02A0HrGXnj/NYP6WZ9jisB0TQVewcJcWL5tbQ/CmRIljf+uGbzHEvWxC
 RRzNj6w0vSoODDaFclfCoKL6BjrOplO8XyQJNfj4kAFGD4vDqYSbFyrP4ScQlWtcUA1qr009NxZ
 ivUFW7hKiQpYGP79q9MWl2hSpFY7rEEFxyDk7e8eDUuWT3J3NjOxnI2YjZG2TPvy+UeMPNPDEV9
 mLHmZKOAIaCfEkD8I6ij8mofgTlLdYsgrbe3ZM/kpmw3TAFGx0hIRja9cWyavrEZe7fKpUxMM95
 Ge2/8UbnHxijHAw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


