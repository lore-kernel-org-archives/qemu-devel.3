Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCDA606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SOiVrwek
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVrX-0005LB-5s; Fri, 18 Dec 2026 06:11:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrN-0005Cf-20
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrK-0003xu-4s
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592245;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=65P4HJmygCDqRHdFFCnZqYca4OhVUv/CBolovWABT28=;
 b=SOiVrweklXDmiI9ZG7I6DrQqy4vZ+bfG4WD9kmT1HPNadMuvzDYuHPtrsT/A8krqSpEf7b
 7lxeH8re12NLseQWeaI7E2jjYzqX/hZ9FSfJtvJefFKlMip/Vils9F0E3+hDi3zkflv3pq
 P4H2MID0FjsKs1Yh5OyrIWxws+skYXI=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-176-E5lNfIbaOUSgzYIQvprN4w-1; Fri,
 18 Dec 2026 11:10:43 +0000
X-MC-Unique: E5lNfIbaOUSgzYIQvprN4w-1
X-Mimecast-MFC-AGG-ID: E5lNfIbaOUSgzYIQvprN4w_1797592241
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 92FEF18003FD; Fri, 18 Dec 2026 11:10:41 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 90A87436; Fri, 18 Dec 2026 11:10:40 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 14/16] net/slirp: add netdev-user-hostfwd-remove QMP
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
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-14-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
 <20261217-adrianf-netdev-user-hostfwd-v2-14-6351528cfae7@siemens.com>
Date: Fri, 18 Dec 2026 15:10:00 +0400
Message-Id: <179759220033.1359500.18266270622601602768.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4105;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=/OYO1LOHMKB8P0pt8RngBZdkmwZC/mzWA6ChfVaEJmE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJRSM2XCR7tOv2UCN27g+HwPguVs7HO5kQYM2h
 AJX78oaWFSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayUUjAAKCRDa6OEJdZac
 5dI+EACQhbOu0lU1h54GApLd/nj8EbqImJCdZyR4rxwnVA+bFUXpUb0ygHalkOxVQfFITslMNvn
 drq6aiHMYVQk8zJsr3fQ6a9h87tl6m5fhw6E8/j5k7I6oWiYRId0QXZe1jsGxnK4fqj3UkTESLN
 KRYBd/y6jA8hIhDiNUJuTui5ZnqNN/QmWqMz3EEuhya8dQLmt6NX6IchhI70p3KxHLRrQjH6cGZ
 C6L7Z5Id8GbBhoKOUEVNmMIQMGJNIyNoyk1QaMm8uXfyAM5PA25moqUhzoue+nxLSrYxk4Pg3cj
 GZ05aeMbPEHtb/D+zP8Evei90fMoQdtT0QqrMNH6WCAQ+EXByYurL5RY6eWFHq8MIzS5zxgJlCA
 ujZLehdeLlSkt9od1M9slmQrLzTMRXQI2EcpaPUHZKFjzerQRoZ1raDntTjDsTaVN+grjL3Ge2W
 1X4vSGlmE6cwFYENwhmHWeHOdfHhhQNNUr3gLtRGdtalvyQhwga0w7TxQZVK5Ps+bK/C+d5gCJ9
 l+dvAnuDRZtXgtBj45dq+qZNnTjbI3Bw+BHpR89PTwfC3h+jp7s4+xlAVF1FWMvJuyBKS7YvLq8
 CqSG3YZV8TGCD4iipSb6dWz5qcFQypqdmLrrQ41SWgq6cVylxBQNzxWC05m7s8G8jAahnvBTJQH
 YKEOVhcC9nmOYAg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add netdev-user-hostfwd-remove as a stable, structured QMP equivalent
> of the "hostfwd_remove" HMP command. It requires the netdev id, takes
> the protocol and host address of the rule, as also returned by
> query-netdev-user-hostfwd, and reports failures as QMP errors.
> 
> Unlike "hostfwd_remove", it can also remove rules that are bound to a Unix
> domain socket.
> 
> Move slirp_remove_hostfwd_rule() and its helper out of the CONFIG_HMP
> block, since the QMP command uses them as well.
> 
> AI-used-for: docs
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
> Message-ID: <20261217-adrianf-netdev-user-hostfwd-v2-14-6351528cfae7@siemens.com>
> ---
>  net/slirp.c   | 129 +++++++++++++++++++++++++++++++---------------------------
>  qapi/net.json |  34 ++++++++++++++++
>  2 files changed, 104 insertions(+), 59 deletions(-)
>
> diff --git a/net/slirp.c b/net/slirp.c
> index 28e77f7e89bb..28b270860883 100644
> --- a/net/slirp.c
> +++ b/net/slirp.c
> @@ -1105,6 +1105,65 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
>      return 0;
>  }
>  
> +static bool slirp_hostfwd_host_equal(NetdevUserHostFwdProtocol protocol_a,
> +                                     SocketAddress *a,
> +                                     NetdevUserHostFwdProtocol protocol_b,
> +                                     SocketAddress *b)
> +{
> +    SlirpHostFwdAddr addr_a, addr_b;
> +    socklen_t len_a, len_b;
> +
> +    if (protocol_a != protocol_b ||
> +        slirp_hostfwd_host_to_sockaddr(protocol_a, a, &addr_a, &len_a,
> +                                       NULL) < 0 ||
> +        slirp_hostfwd_host_to_sockaddr(protocol_b, b, &addr_b, &len_b,
> +                                       NULL) < 0) {
> +        return false;
> +    }
> +    return len_a == len_b && !memcmp(&addr_a, &addr_b, len_a);
> +}
> +
> +static int slirp_remove_hostfwd_rule(SlirpState *s,
> +                                     NetdevUserHostFwdProtocol protocol,
> +                                     SocketAddress *host, Error **errp)
> +{
> +    SlirpHostFwdAddr host_addr;
> +    socklen_t host_addr_size;
> +    GSList *entry;
> +    int err;
> +
> +    if (slirp_hostfwd_host_to_sockaddr(protocol, host, &host_addr,
> +                                       &host_addr_size, errp) < 0) {
> +        return -1;
> +    }
> +
> +#if SLIRP_CHECK_VERSION(4, 5, 0)
> +    err = slirp_remove_hostxfwd(s->slirp, &host_addr.sa, host_addr_size,
> +            protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP ?
> +            SLIRP_HOSTFWD_UDP : 0);
> +#else
> +    err = slirp_remove_hostfwd(s->slirp,
> +            protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP,
> +            host_addr.in.sin_addr, ntohs(host_addr.in.sin_port));
> +#endif
> +    if (err) {
> +        error_setg(errp, "host forwarding rule not found");
> +        return -1;
> +    }
> +
> +    for (entry = s->hostfwds; entry; entry = entry->next) {
> +        NetdevUserHostFwd *fwd = entry->data;
> +
> +        if (slirp_hostfwd_host_equal(fwd->protocol, fwd->host,
> +                                     protocol, host)) {
> +            s->hostfwds = g_slist_delete_link(s->hostfwds, entry);
> +            qapi_free_NetdevUserHostFwd(fwd);
> +            break;
> +        }
> +    }
> +    return 0;
> +}
> +
>  static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
>  {
>      g_autoptr(NetdevUserHostFwd) fwd = slirp_parse_hostfwd(redir_str, errp);
> @@ -1176,66 +1235,18 @@ NetdevUserHostFwd *qmp_netdev_user_hostfwd_add(const char *id,
>      return QAPI_CLONE(NetdevUserHostFwd, g_slist_last(s->hostfwds)->data);
>  }
>  
> +void qmp_netdev_user_hostfwd_remove(const char *id, bool has_protocol,

"if (!has_protocol) { protocol = NETDEV_USER_HOST_FWD_PROTOCOL_TCP; }",
so reordering NetdevUserHostFwdProtocol cannot silently change the
default.

otherwise
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


