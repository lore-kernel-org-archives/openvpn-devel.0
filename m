Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221A2606A333
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lvKo2FLl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dOQeu6iX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LODVzJXg;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WJ2tQX5A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=58laXv4HmrlzIgXPuIrQNCDTZ7XdMXN+YojD/VVqk7M=; b=lvKo2FLlB2WueZjm4K/1UhJS6l
	xkLUPX2aUf+VamFojS1Ho6xjFOuyTaLHQyaQ9/ej0s0qBER9vK7sAdiGYRmbbxKhmefJRGdHkqspa
	zc8ZpEdYfozihItajeDiLd91nmvG31aJSaCpnJyD6RD/4yL4ydF8DJOL2ZuOIZLtuJeI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfxcx-000000000U1-3CcM;
	Tue, 22 Dec 2026 11:01:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfxcw-000000000Tu-2PU9
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 11:01:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JpOHhgHO+nKdalJMXQWcp+6Q6fcG8FqFkbtLSm+xkQA=; b=dOQeu6iXuR55aajMt2Tj6vT/5F
 isEMMgFwGOh0Ri1nXExNRf8HGeujLw+PuxChSYCJ5PGxAPAn1Z4463hrmaWyXHY+V+HKEBZek7FeF
 JyD7kge9DRX/fUHxel6KJSB2n1NikSpnRO3I1AfVuuO8sjUjKZCm8oPlV2/7/vQfQ0FE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JpOHhgHO+nKdalJMXQWcp+6Q6fcG8FqFkbtLSm+xkQA=; b=LODVzJXgYw3VPjfcOKkGDD6QTj
 Yt0Gvn9w2qhHBIgQgOGZYZFqBg24hHjAX1bs7T4dsQPNBzWZUk3HbpChKiNUZ80pFX40/nnr2menr
 AfleV28LVHRaaDhmIiOeKJEZ7MycpwQLivv8V1/bsdSZpzKmR35MqyqWHQIH7dcQM5CE=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfxct-000000007hm-12Jn for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 11:01:54 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4ed8035ab61so426112f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 03:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797937305; x=1798542105; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JpOHhgHO+nKdalJMXQWcp+6Q6fcG8FqFkbtLSm+xkQA=;
 b=WJ2tQX5A8fO1Fe0ip+GRMGInTp0RF2Fl0rexj5aDmAM2c3pm5IqHhir1WKjhMay/ob
 AlHEOGjefGvzUSY7VI8gHe4X2P/TsyJniRjxvW2L/3IJHR/+HtcdUB3D4JKrld3eRIMB
 nlU4mqA711wQSxEEUHIigI9z/7qKohhhBj/uIU4Wi3f7WoSqa3VaNRejXhsseA5hw0jc
 OUBkto9WIJyI2O7CGhqoxxM1s2fE8FBAKs5AHKs1KGb38p6/BCEtRqf+kKdjz5lbdTvT
 22PVRW60Erha/b5w/o7pXN93//W9qJ1iUVwYmGTTgimKP3cMiTpjVoKL1/tfRtACFUuH
 vpGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937305; x=1798542105;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JpOHhgHO+nKdalJMXQWcp+6Q6fcG8FqFkbtLSm+xkQA=;
 b=nIV1CfWauxqj+t/qUtJ2UdyPBD2lFR8S/cXCvyHjRJdrzmIBed99q1Sn3IOiEOdzc+
 T2T+XIoBKCCB5Biu+Aog3r3VC7cUTuvGQpVWbD+8NG7fhZJpbr0+jfqATKClx1Rnm5H8
 u9srTNyQKRGKOswvZ/35dzEqJ5dnugX9Nfh5cepFg2Yg7vid9aLqEYeComnIzTRWC3Mr
 xmnWAuPK6xdDQjl7pjWQEzSKsWMEZmo46kpt31JWrXcqV/3P2Xp52LRMb0zenzpA18ZG
 rQFxJCQm11/KdNC1BACPTSO+BLjjlPU66vlIuFj4/TPcuaaeJooVKtl8/HrOqo7rA8A5
 SJYA==
X-Gm-Message-State: AB4q+uE46Ovq2MGmVMf9v5ypsMUwgcQD3O1pmmu4w93Z7nFOE4Zv69W9
 1uXpOod4nX8Ur3Q29yFVnsILHSgYiFOO9HVJXspwU3H77EvfhO2oaEK0ghmLxS6qlDNNVjjwm22
 dT0kiBTzoohztOWJIVskOAMyOKUd+X//frI8mFzKZ8HC0yvfeYQz7sf5T0KrgOLDcVA6sWucuOC
 EYbS/c6g==
X-Gm-Gg: AZFdTZeEH/QQnt5JbztyhDMpwkKQzwPTrdWnN/PTHJQ/jYHulicUGzf/s9IK91x7gYP
 Y3pUfz/C1tE6QOQzGV+UMsQj+sAF0EkLwxW/cAm1CerJrQVr0o3S875nYMU2tPmHgmBquR6dtGa
 P6Gb1VMMnpYemXRlWPmnpPsSKuRZ7Wyxm7XSL62LMLqVUqohG4zD3q60Oybhz4PIfX0/aohd3rd
 senVLmn68ytbg2hNJkmzE5PVHGltGC7Vb9aysiLDOmDxbiO7LaYYTke93w4vclqO3tkarBuIF16
 DLutFdAeCnWr06wLlxmwaE4zELEZi/1VQCekgMI7OBYKW9ceTqRbzqCG0PtVTb4l7WYnCJf1SZB
 ePeLNKM0u9+MGgyZYkJV2U/9+gS7POr3iUq7hbhTFXxHpLXufwwVD61t2HzFWiDjQIKILlOrqgk
 dQQ+sL4n9nq7b/Yr68nXq7PfS+eLTZPOthmZ16OrBG5ipCA9OwdJJsgxwAvfTcIblT6hgdWqefx
 7RccOkWnMMML3SWSsaGd5sY531x7aKK3Fgi7G3z4KqtwtDu5/uX5w4SkOdp7XKIyFn6e0P1ThVl
 Kzd43L2t4dGgenm7eYvrW1vuZ2+VuSAAo+Ix3fRXlbJpbS67ww9GByEoLV6aDeQH1VJ/qRVkzsL
 ZnzdZn3536eG7QHo2GuA+3sn012nFaEchAJQeZgLTPihMyJHmX8pTiXn1iC5jBM65vJOGn3DFOL
 juuzsbyiv1BoS15qMRGAsbmRP1dEpqd1gLmxi8Dw==
X-Received: by 2002:a05:6000:2b85:b0:4e8:8dcf:f279 with SMTP id
 ffacd0b85a97d-4eff7c2258dmr3112435f8f.22.1797937304337; 
 Tue, 22 Dec 2026 03:01:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8a077ccsm6399575f8f.26.2026.12.22.03.01.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:01:43 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 11:01:43 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I2465f50dbc2de5a018d27a4e7fe9e8e6bede553f
X-Gerrit-Change-Number: 2463
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2463?usp=email>
X-Gerrit-Commit: 7f8f7928eb8dd0424dc9bb67c2667b71ccb22817
References: <gerrit.1797937301000.I2465f50dbc2de5a018d27a4e7fe9e8e6bede553f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTM3MzAxMDAwLkkyNDY1ZjUwZGJjMmRlNWEwMThkMjdhNGU3ZmU5ZThlNmJlZGU1NTNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a785ab28dbb1107afe2498ce8c83ab359bb59753-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfxct-000000007hm-12Jn
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: fix address
 list leak with --preresolve
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2381935961987073260=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2381935961987073260==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TsOz3iiUCZc="; charset=UTF-8

--TsOz3iiUCZc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2463?usp=3Demail

to review the following change=2E
=


Change subject: socket: fix address list leak with --preresolve
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

socket: fix address li=
st leak with --preresolve

With --preresolve, we assumed that the remote an=
d bind address lists of
a connection come from the DNS cache, and never fre=
ed them=2E But
resolve_remote() and resolve_bind_local() fall back to a fre=
sh
getaddrinfo() if the cache has no matching entry, and that happens in
co=
mmon setups=2E --local sets the address family after the remote was
prereso=
lved with AF_UNSPEC, so the remote lookup misses=2E --preresolve
skips a bi=
nd address without --local, so --lport alone misses too, as
does --lport in=
 a connection block=2E We leaked those lists on every
connection attempt=2E=


Remember whether each list came from the DNS cache, and free it unless
it=
 did=2E

Change-Id: I2465f50dbc2de5a018d27a4e7fe9e8e6bede553f
Signed-off-by=
: Steffan Karger <steffan@karger=2Eme>
---
M src/openvpn/init=2Ec
M src/ope=
nvpn/socket=2Ec
M src/openvpn/socket=2Eh
3 files changed, 14 insertions(+),=
 8 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn re=
fs/changes/63/2463/1

diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=
=2Ec
index fdb26ab=2E=2E298cd92 100644
--- a/src/openvpn/init=2Ec
+++ b/src=
/openvpn/init=2Ec
@@ -485,13 +485,14 @@
  * Clear the remote address list
 =
 */
 static void
-clear_remote_addrlist(struct link_socket_addr *lsa, bool =
free)
+clear_remote_addrlist(struct link_socket_addr *lsa)
 {
-    if (lsa-=
>remote_list && free)
+    if (lsa->remote_list && !lsa->remote_list_cached=
)
     {
         freeaddrinfo(lsa->remote_list);
     }
     lsa->remote_l=
ist =3D NULL;
+    lsa->remote_list_cached =3D false;
     lsa->current_rem=
ote =3D NULL;
 }
 
@@ -540,8 +541,7 @@
                      */
           =
          if (c->c1=2Elink_socket_addrs[0]=2Eremote_list)
                 =
    {
-                        clear_remote_addrlist(&c->c1=2Elink_socket_a=
ddrs[0],
-                                              !c->options=2Eresol=
ve_in_advance);
+                        clear_remote_addrlist(&c->c1=2Elin=
k_socket_addrs[0]);
                     }
 
                     /* close_=
instance should have cleared the addrinfo objects */
@@ -3890,7 +3890,7 @@
=
                        && c->c1=2Elink_socket_addrs[0]=2Ecurrent_remote->a=
i_next)
                       || c->options=2Eno_advance)))))
     {
-    =
    clear_remote_addrlist(&c->c1=2Elink_socket_addrs[0], !c->options=2Ereso=
lve_in_advance);
+        clear_remote_addrlist(&c->c1=2Elink_socket_addrs[=
0]);
     }
 
     /* Clear the remote actual address when persist_remote_i=
p is not in use */
@@ -3906,12 +3906,14 @@
     {
         for (int i =3D 0=
; i < c->c1=2Elink_sockets_num; i++)
         {
-            if (c->c1=2Eli=
nk_socket_addrs[i]=2Ebind_local && !c->options=2Eresolve_in_advance)
+     =
       struct link_socket_addr *lsa =3D &c->c1=2Elink_socket_addrs[i];
+   =
         if (lsa->bind_local && !lsa->bind_local_cached)
             {
-  =
              freeaddrinfo(c->c1=2Elink_socket_addrs[i]=2Ebind_local);
+   =
             freeaddrinfo(lsa->bind_local);
             }
 
-            c=
->c1=2Elink_socket_addrs[i]=2Ebind_local =3D NULL;
+            lsa->bind_l=
ocal =3D NULL;
+            lsa->bind_local_cached =3D false;
         }
  =
   }
 }
diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index =
27b4236=2E=2E867ded3 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/=
socket=2Ec
@@ -860,6 +860,7 @@
         /* will return AF_{INET|INET6}from =
local_host */
         status =3D get_cached_dns_entry(sock->dns_cache, soc=
k->local_host, sock->local_port, sock->info=2Eaf,
                         =
              flags, &sock->info=2Elsa->bind_local);
+        sock->info=2E=
lsa->bind_local_cached =3D (status =3D=3D 0);
 
         if (status)
      =
   {
@@ -950,6 +951,7 @@
 
             status =3D get_cached_dns_entry(soc=
k->dns_cache, sock->remote_host, sock->remote_port,
                       =
                    sock->info=2Eaf, flags, &ai);
+            sock->info=
=2Elsa->remote_list_cached =3D (status =3D=3D 0);
             if (status)
=
             {
                 status =3D openvpn_getaddrinfo(flags, sock-=
>remote_host, sock->remote_port, retry,
diff --git a/src/openvpn/socket=2Eh=
 b/src/openvpn/socket=2Eh
index cc9519b=2E=2E41d1fa3 100644
--- a/src/openv=
pn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -66,7 +66,9 @@
 struct link_s=
ocket_addr
 {
     struct addrinfo *bind_local;
+    bool bind_local_cached=
;           /* bind_local is owned by the DNS cache */
     struct addrinfo=
 *remote_list;     /* complete remote list */
+    bool remote_list_cached;=
          /* remote_list is owned by the DNS cache */
     struct addrinfo =
*current_remote;  /* remote used in the
                                   =
     * current connection attempt */
     struct link_socket_actual actual;=
 /* reply to this address */

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2463?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerr=
it-Change-Id: I2465f50dbc2de5a018d27a4e7fe9e8e6bede553f
Gerrit-Change-Numbe=
r: 2463
Gerrit-PatchSet: 1
Gerrit-Owner: Steffan Karger <steffan@karger=2Em=
e>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: op=
envpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>

--TsOz3iiUCZc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Steffan Karger would like Arn=
e Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2463?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">socket: fix address list leak with --preresolve<br><br>With -=
-preresolve, we assumed that the remote and bind address lists of<br>a conn=
ection come from the DNS cache, and never freed them=2E But<br>resolve_remo=
te() and resolve_bind_local() fall back to a fresh<br>getaddrinfo() if the =
cache has no matching entry, and that happens in<br>common setups=2E --loca=
l sets the address family after the remote was<br>preresolved with AF_UNSPE=
C, so the remote lookup misses=2E --preresolve<br>skips a bind address with=
out --local, so --lport alone misses too, as<br>does --lport in a connectio=
n block=2E We leaked those lists on every<br>connection attempt=2E<br><br>R=
emember whether each list came from the DNS cache, and free it unless<br>it=
 did=2E<br><br>Change-Id: I2465f50dbc2de5a018d27a4e7fe9e8e6bede553f<br>Sign=
ed-off-by: Steffan Karger &lt;steffan@karger=2Eme&gt;<br>---<br>M src/openv=
pn/init=2Ec<br>M src/openvpn/socket=2Ec<br>M src/openvpn/socket=2Eh<br>3 fi=
les changed, 14 insertions(+), 8 deletions(-)<br><br></pre><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/63/2463/1</p=
re><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
<span>diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><s=
pan>index fdb26ab=2E=2E298cd92 100644</span><br><span>--- a/src/openvpn/ini=
t=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -485,13=
 +485,14 @@</span><br><span>  * Clear the remote address list</span><br><sp=
an>  */</span><br><span> static void</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-clear_remote_addrlist(struct link_socket_addr *lsa, bool fre=
e)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+clear_remote_addr=
list(struct link_socket_addr *lsa)</span><br><span> {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    if (lsa-&gt;remote_list &amp;&amp; free=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (lsa-&gt;re=
mote_list &amp;&amp; !lsa-&gt;remote_list_cached)</span><br><span>     {</s=
pan><br><span>         freeaddrinfo(lsa-&gt;remote_list);</span><br><span> =
    }</span><br><span>     lsa-&gt;remote_list =3D NULL;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    lsa-&gt;remote_list_cached =3D fal=
se;</span><br><span>     lsa-&gt;current_remote =3D NULL;</span><br><span> =
}</span><br><span> </span><br><span>@@ -540,8 +541,7 @@</span><br><span>   =
                   */</span><br><span>                     if (c-&gt;c1=2El=
ink_socket_addrs[0]=2Eremote_list)</span><br><span>                     {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                       =
 clear_remote_addrlist(&amp;c-&gt;c1=2Elink_socket_addrs[0],</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-                                    =
          !c-&gt;options=2Eresolve_in_advance);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                        clear_remote_addrlist(&=
amp;c-&gt;c1=2Elink_socket_addrs[0]);</span><br><span>                     =
}</span><br><span> </span><br><span>                     /* close_instance =
should have cleared the addrinfo objects */</span><br><span>@@ -3890,7 +389=
0,7 @@</span><br><span>                        &amp;&amp; c-&gt;c1=2Elink_s=
ocket_addrs[0]=2Ecurrent_remote-&gt;ai_next)</span><br><span>              =
         || c-&gt;options=2Eno_advance)))))</span><br><span>     {</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        clear_remote_addrlist(=
&amp;c-&gt;c1=2Elink_socket_addrs[0], !c-&gt;options=2Eresolve_in_advance);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        clear_remot=
e_addrlist(&amp;c-&gt;c1=2Elink_socket_addrs[0]);</span><br><span>     }</s=
pan><br><span> </span><br><span>     /* Clear the remote actual address whe=
n persist_remote_ip is not in use */</span><br><span>@@ -3906,12 +3906,14 @=
@</span><br><span>     {</span><br><span>         for (int i =3D 0; i &lt; =
c-&gt;c1=2Elink_sockets_num; i++)</span><br><span>         {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-            if (c-&gt;c1=2Elink_sock=
et_addrs[i]=2Ebind_local &amp;&amp; !c-&gt;options=2Eresolve_in_advance)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            struct lin=
k_socket_addr *lsa =3D &amp;c-&gt;c1=2Elink_socket_addrs[i];</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            if (lsa-&gt;bind_local=
 &amp;&amp; !lsa-&gt;bind_local_cached)</span><br><span>             {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-                freeaddrin=
fo(c-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                freeaddrinfo(lsa-&gt;bind_loc=
al);</span><br><span>             }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            c-&gt;c1=2Elink_socket_addrs[i]=
=2Ebind_local =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            lsa-&gt;bind_local =3D NULL;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            lsa-&gt;bind_local_cached =3D false;</=
span><br><span>         }</span><br><span>     }</span><br><span> }</span><=
br><span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span=
><br><span>index 27b4236=2E=2E867ded3 100644</span><br><span>--- a/src/open=
vpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><span=
>@@ -860,6 +860,7 @@</span><br><span>         /* will return AF_{INET|INET6=
}from local_host */</span><br><span>         status =3D get_cached_dns_entr=
y(sock-&gt;dns_cache, sock-&gt;local_host, sock-&gt;local_port, sock-&gt;in=
fo=2Eaf,</span><br><span>                                       flags, &amp=
;sock-&gt;info=2Elsa-&gt;bind_local);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        sock-&gt;info=2Elsa-&gt;bind_local_cached =3D (st=
atus =3D=3D 0);</span><br><span> </span><br><span>         if (status)</spa=
n><br><span>         {</span><br><span>@@ -950,6 +951,7 @@</span><br><span>=
 </span><br><span>             status =3D get_cached_dns_entry(sock-&gt;dns=
_cache, sock-&gt;remote_host, sock-&gt;remote_port,</span><br><span>       =
                                    sock-&gt;info=2Eaf, flags, &amp;ai);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            sock-&gt;i=
nfo=2Elsa-&gt;remote_list_cached =3D (status =3D=3D 0);</span><br><span>   =
          if (status)</span><br><span>             {</span><br><span>      =
           status =3D openvpn_getaddrinfo(flags, sock-&gt;remote_host, sock=
-&gt;remote_port, retry,</span><br><span>diff --git a/src/openvpn/socket=2E=
h b/src/openvpn/socket=2Eh</span><br><span>index cc9519b=2E=2E41d1fa3 10064=
4</span><br><span>--- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/op=
envpn/socket=2Eh</span><br><span>@@ -66,7 +66,9 @@</span><br><span> struct =
link_socket_addr</span><br><span> {</span><br><span>     struct addrinfo *b=
ind_local;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool =
bind_local_cached;           /* bind_local is owned by the DNS cache */</sp=
an><br><span>     struct addrinfo *remote_list;     /* complete remote list=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool remote_=
list_cached;          /* remote_list is owned by the DNS cache */</span><br=
><span>     struct addrinfo *current_remote;  /* remote used in the</span><=
br><span>                                        * current connection attem=
pt */</span><br><span>     struct link_socket_actual actual; /* reply to th=
is address */</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2463?usp=3Demail">change 2463</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2463?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: I2465f50dbc2de5a01=
8d27a4e7fe9e8e6bede553f </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2463 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<=
div style=3D"display:none"> Gerrit-Owner: Steffan Karger &lt;steffan@karger=
=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe=
 &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ger=
rit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div=
>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-open=
vpn@rfc2549=2Eorg&gt; </div>

</body></html>
--TsOz3iiUCZc=--


--===============2381935961987073260==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2381935961987073260==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2381935961987073260==--

