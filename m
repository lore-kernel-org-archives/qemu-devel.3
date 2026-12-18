Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D4A606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HFghQLvG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVr6-0004rK-La; Fri, 18 Dec 2026 06:10:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVr4-0004pm-IO
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVr2-0008Li-MQ
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592227;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=BEKTb+KuXI1yJ79hue6EVXp9KC5hCbrnXfU1OwxspBo=;
 b=HFghQLvGiY6j0KHJJB/ybcxKf6JSSlOTc/f9Iy8RB1MhmXOeV+mbaoIla5KS5rum7ZLlQx
 x3nR6v+aJnhEZYp7jocsgj5qR6uuZZEufFUGRKU7F8uRy5U5Ppp9Vs2d1Zi/Pn0zaQJc6Y
 Nfz/BmfkQeSLfOCDERUZI/w2cIleCK0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-562-Ln0LwC4XNsadYsbwxFi0MQ-1; Fri,
 18 Dec 2026 11:10:25 +0000
X-MC-Unique: Ln0LwC4XNsadYsbwxFi0MQ-1
X-Mimecast-MFC-AGG-ID: Ln0LwC4XNsadYsbwxFi0MQ_1797592224
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id CB32119560B9; Fri, 18 Dec 2026 11:10:23 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 60991180047A; Fri, 18 Dec 2026 11:10:22 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 09/16] net/slirp: keep track of active host
 forwarding rules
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
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-9-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
 <20261217-adrianf-netdev-user-hostfwd-v2-9-6351528cfae7@siemens.com>
Date: Fri, 18 Dec 2026 15:10:00 +0400
Message-Id: <179759220027.1359500.12706040345609841086.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=7953;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=wgHTl9Lg3rpCfNA2mNf6S6KrqlxUQ0xrZs1S+tdqgT0=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJRSL3+JI8Y0gwKYcDsQEBkf5AaJzgda/1Vd98
 XBeN3eT1lCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayUUiwAKCRDa6OEJdZac
 5W2jD/9Tf9FiDrMitooTSzHf9P7NVhzli+ucvoI8cP43ocjpj0p6audh+G9Cs07NugUoMLLs3vy
 rFRHATGO8+VcEO6vueylon0phDNNqCfr7Bpa8OlcghdVmZ19kuz8hxy24HAR0tK6PzFM03UZwvm
 RLxVZl9WGOg82hdXT9bjNEGpDSQHoyrVvCY17ib3gZV6K+zwFE4d2e5799LEkkhjoNjCt6RL2dD
 H1h+gwV1itTnsEgtJw+xhJmCbEguenHKlz10ChOJakO0jUzoImeD2FtSzZrd8AWemO3OfAaEJU7
 D/BBnVOnEAyAiTMzuZ/iRWrO1ZPu33LYnyq+SkYOvbAdlFZCDbIy7+heCor0qqnOke9MZxZ2JeP
 7aD2yUB5aWUGvCKSet32KLPOwHHplA3uRfppbPVHTsTDDeuf8OPlxnGzWXwFMOecUF9cu7XgoiW
 dADadON/Atq+26TWikpiMD44GMnLcg099jUXfTgBSHZoypxeC4SGaYwLA8sPuJJEjYFTfVmBwvI
 TSBsjU8tOrYQybHj7WGGUz1C6e3YDXYKlAlHlUsxzPtqqfz4BqL6UsANszVxU0Qv4v45OhZfOu2
 Dkm3nkeZAnnc3t8qnd68/5cnZlqXrZ7/F+Q0hTnXNj1xRybwHenUkVoA+/8PTGIvxvKMALpeFPT
 w+4W+WuUj5yZNHA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> libslirp does not provide a way to enumerate the host forwarding rules
> of a stack other than the human readable output of
> slirp_connection_info(). Management applications that need to know
> which rules are active, e.g. because they let QEMU fall back to another
> host port when the preferred one is in use, have to parse that text.
> 
> Record every successfully added rule, from "-netdev user,hostfwd=..."
> as well as from "hostfwd_add", per stack, with the host address
> normalized. Remove the record again when the rule is removed.
> 
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
> Message-ID: <20261217-adrianf-netdev-user-hostfwd-v2-9-6351528cfae7@siemens.com>
> ---
>  net/slirp.c | 95 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 94 insertions(+), 1 deletion(-)
>
> diff --git a/net/slirp.c b/net/slirp.c
> index 4c65a9bff065..2dfa222c381c 100644
> --- a/net/slirp.c
> +++ b/net/slirp.c
> @@ -44,7 +44,9 @@
>  #include "system/system.h"
>  #include "qemu/cutils.h"
>  #include "qapi/error.h"
> +#include "qapi/clone-visitor.h"
>  #include "qapi/qapi-commands-net.h"
> +#include "qapi/qapi-visit-net.h"
>  #include "qobject/qdict.h"
>  #include "util.h"
>  #include "migration/register.h"
> @@ -99,6 +101,10 @@ typedef struct SlirpState {
>      gchar *smb_dir;
>  #endif
>      GSList *fwd;
> +    /* active host forwarding rules, as NetdevUserHostFwd */
> +    GSList *hostfwds;
> +    /* guest address of host forwarding rules without one */
> +    struct in_addr vdhcp_start;
>  } SlirpState;
>  
>  static struct slirp_config_str *slirp_configs;
> @@ -152,6 +158,8 @@ static void net_slirp_cleanup(NetClientState *nc)
>      SlirpState *s = DO_UPCAST(SlirpState, nc, nc);
>  
>      g_slist_free_full(s->fwd, slirp_free_fwd);
> +    g_slist_free_full(s->hostfwds,
> +                      (GDestroyNotify)qapi_free_NetdevUserHostFwd);
>      main_loop_poll_remove_notifier(&s->poll_notifier);
>      unregister_savevm(NULL, "slirp", s->slirp);
>      slirp_cleanup(s->slirp);
> @@ -657,6 +665,7 @@ static int net_slirp_init(NetClientState *peer, const char *model,
>      cfg.vdnssearch = dnssearch;
>      cfg.vdomainname = vdomainname;
>      s->slirp = slirp_new(&cfg, &slirp_cb, s);
> +    s->vdhcp_start = dhcp;
>      QTAILQ_INSERT_TAIL(&slirp_stacks, s, entry);
>  
>      /*
> @@ -939,6 +948,32 @@ static NetdevUserHostFwd *slirp_parse_hostfwd(const char *redir_str,
>      return NULL;
>  }
>  
> +#if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
> +static bool slirp_unix_hostfwd_in_use(const char *path, const struct stat *st)
> +{
> +    SlirpState *stack;
> +
> +    QTAILQ_FOREACH(stack, &slirp_stacks, entry) {
> +        for (GSList *e = stack->hostfwds; e; e = e->next) {
> +            NetdevUserHostFwd *rule = e->data;
> +            const char *other;
> +            struct stat sb;
> +
> +            if (rule->host->type != SOCKET_ADDRESS_TYPE_UNIX) {
> +                continue;
> +            }
> +            other = rule->host->u.q_unix.path;
> +            if (!strcmp(other, path) ||
> +                (st && stat(other, &sb) == 0 &&
> +                 sb.st_dev == st->st_dev && sb.st_ino == st->st_ino)) {
> +                return true;
> +            }
> +        }
> +    }
> +    return false;
> +}
> +#endif
> +
>  static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
>                                    Error **errp)
>  {
> @@ -965,6 +1000,13 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
>                     rule);
>          return -1;
>      }
> +    if (!guest_addr.sin_addr.s_addr) {
> +        /*
> +         * An empty guest address means the first DHCP address, as in
> +         * libslirp; resolve it here as well to record the effective address.
> +         */
> +        guest_addr.sin_addr = s->vdhcp_start;
> +    }
>      if (qemu_strtoui(fwd->guest->port, NULL, 10, &guest_port) ||
>          guest_port < 1 || guest_port > 65535) {
>          error_setg(errp, "Invalid host forwarding rule '%s': Bad guest port",
> @@ -976,8 +1018,15 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
>  #if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
>      if (host_addr.sa.sa_family == AF_UNIX) {
>          struct stat st;
> +        bool exists = stat(host_addr.un.sun_path, &st) == 0;
>  
> -        if (stat(host_addr.un.sun_path, &st) == 0) {
> +        if (slirp_unix_hostfwd_in_use(host_addr.un.sun_path,
> +                                      exists ? &st : NULL)) {
> +            error_setg(errp, "Unix forwarding socket '%s' already in use",
> +                       host_addr.un.sun_path);
> +            return -1;
> +        }
> +        if (exists) {
>              if (!S_ISSOCK(st.st_mode)) {
>                  error_setg(errp, "Could not set up host forwarding rule '%s': "
>                             "file exists and it's not unix socket", rule);
> @@ -1012,6 +1061,20 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
>                           "Could not set up host forwarding rule '%s'", rule);
>          return -1;
>      }
> +
> +    fwd = QAPI_CLONE(NetdevUserHostFwd, fwd);
> +    fwd->has_protocol = true;
> +    g_free(fwd->guest->host);
> +    fwd->guest->host = g_strdup(inet_ntoa(guest_addr.sin_addr));
> +    g_free(fwd->guest->port);
> +    fwd->guest->port = g_strdup_printf("%u", guest_port);
> +    if (host_addr.sa.sa_family == AF_INET) {
> +        InetSocketAddress *inet = &fwd->host->u.inet;
> +
> +        g_free(inet->host);
> +        inet->host = g_strdup(inet_ntoa(host_addr.in.sin_addr));
> +    }
> +    s->hostfwds = g_slist_append(s->hostfwds, fwd);
>      return 0;
>  }
>  
> @@ -1026,12 +1089,31 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
>  }
>  
>  #ifdef CONFIG_HMP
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
>  static int slirp_remove_hostfwd_rule(SlirpState *s,
>                                       NetdevUserHostFwdProtocol protocol,
>                                       SocketAddress *host, Error **errp)
>  {
>      SlirpHostFwdAddr host_addr;
>      socklen_t host_addr_size;
> +    GSList *entry;
>      int err;
>  
>      if (slirp_hostfwd_host_to_sockaddr(protocol, host, &host_addr,
> @@ -1052,6 +1134,17 @@ static int slirp_remove_hostfwd_rule(SlirpState *s,
>          error_setg(errp, "host forwarding rule not found");
>          return -1;
>      }
> +
> +    for (entry = s->hostfwds; entry; entry = entry->next) {
> +        NetdevUserHostFwd *fwd = entry->data;
> +
> +        if (slirp_hostfwd_host_equal(fwd->protocol, fwd->host,
> +                                     protocol, host)) {
> +            s->hostfwds = g_slist_delete_link(s->hostfwds, entry);
> +            qapi_free_NetdevUserHostFwd(fwd);
> +            break;

Maybe warn if slirp_remove_hostxfwd() succeeded by no matchin rule was
found?

otherwise, lgtm

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


